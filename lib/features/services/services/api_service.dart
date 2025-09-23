import 'dart:convert';

import 'package:dio/dio.dart';
import '../data/models/service_category.dart';
import '../data/models/service_offer.dart';
import '../data/models/service_request.dart';

class ApiService {
  final Dio _dio;
  final String _baseUrl = "http://127.0.0.1:9000/api";

  // نضيف متغيرات لحفظ بيانات الاعتماد
  final String? _username;
  final String? _password;

  ApiService(this._dio, {String? username, String? password})
      : _username = username,
        _password = password {
    // إذا تم توفير اسم مستخدم وكلمة مرور، نضيف رأس التفويض
    if (_username != null && _password != null) {
      _dio.options.headers['Authorization'] =
      'Basic ${base64Encode(utf8.encode('$_username:$_password'))}';
    }
  }

  // جلب قائمة طلبات الخدمة
  Future<List<ServiceRequest_Services>> getServiceRequests({
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/service-requests/',
        queryParameters: {
          'page': page,
          'limit': limit,
        },
      );

      final List<dynamic> data = response.data;
      return data.map((item) => ServiceRequest_Services.fromJson(item)).toList();
    } on DioException catch (e) {
      throw Exception('فشل في جلب الطلبات: ${e.message}');
    }
  }

  // جلب تفاصيل طلب خدمة معين
  Future<ServiceRequest_Services> getServiceRequestById(int requestId) async {
    try {
      final response = await _dio.get('$_baseUrl/service-requests/$requestId/');
      return ServiceRequest_Services.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception('فشل في جلب تفاصيل الطلب: ${e.message}');
    }
  }

  // إنشاء طلب خدمة جديد
  Future<ServiceRequest_Services> createServiceRequest({
    required int customerId,
    required String serviceType,
    required String city,
    required String region,
    String? additionalInfo,
    DateTime? preferredDate,
    String? preferredTime,
    required String scheduleType, // "specific" أو "flexible"
    List<String>? flexibleScheduleDays,
    List<String>? flexibleTimeSlots,
    required String description,
    required String budgetType, // "hourly" أو "fixed"
    String? budgetMinHourly,
    String? budgetMaxHourly,
    String? fixedPriceOffer,
    List<String>? preferredQualifications,
    List<int>? attachmentIds, // معرفات المرفقات المسبقة الرفع (إن وجدت)
  }) async {
    try {
      // نستخدم FormData لأن الـ API يتوقع multipart/form-data
      final formData = FormData.fromMap({
        'customer_id': customerId,
        'service_type': serviceType,
        'city': city,
        'region': region,
        'description': description,
        'budget_type': budgetType,
        if (additionalInfo != null) 'additional_info': additionalInfo,
        if (preferredDate != null)
          'preferred_date': preferredDate.toIso8601String().split('T')[0],
        if (preferredTime != null) 'preferred_time': preferredTime,
        'schedule_type': scheduleType,
        if (flexibleScheduleDays != null && flexibleScheduleDays.isNotEmpty)
          'flexible_schedule_days': flexibleScheduleDays,
        if (flexibleTimeSlots != null && flexibleTimeSlots.isNotEmpty)
          'flexible_time_slots': flexibleTimeSlots,
        if (budgetMinHourly != null) 'budget_min_hourly': budgetMinHourly,
        if (budgetMaxHourly != null) 'budget_max_hourly': budgetMaxHourly,
        if (fixedPriceOffer != null) 'fixed_price_offer': fixedPriceOffer,
        if (preferredQualifications != null && preferredQualifications.isNotEmpty)
          'preferred_qualifications': preferredQualifications,
        // ملاحظة: رفع الملفات الفعلية يحتاج معالجة منفصلة
        // if (attachments != null) ... سنضيفها لاحقًا
      });

      final response = await _dio.post(
        '$_baseUrl/service-requests/create/',
        data: formData,
      );

      return ServiceRequest_Services.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception('فشل في إنشاء طلب الخدمة: ${e.message}');
    }
  }

  // جلب قائمة العروض
  Future<List<ServiceOffer>> getOffers({
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/offers/',
        queryParameters: {
          'page': page,
          'limit': limit,
        },
      );

      final List<dynamic> data = response.data;
      return data.map((item) => ServiceOffer.fromJson(item)).toList();
    } on DioException catch (e) {
      throw Exception('فشل في جلب العروض: ${e.message}');
    }
  }

  // جلب قائمة العروض الخاصة بطلب معين (واجهة العميل)
  Future<List<ServiceOffer>> getCustomerOffersForRequest(int requestId) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/customer/offers/',
        queryParameters: {
          'requestId': requestId,
        },
      );

      final List<dynamic> data = response.data;
      return data.map((item) => ServiceOffer.fromJson(item)).toList();
    } on DioException catch (e) {
      throw Exception('فشل في جلب عروض الطلب: ${e.message}');
    }
  }

  // جلب قائمة طلبات الخدمة لمقدم الخدمة (Provider)
  Future<List<ServiceRequest_Services>> getProviderRequests({
    required int providerId,
    String? serviceType,
    bool? showNewOnly,
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/provider/requests/',
        queryParameters: {
          if (serviceType != null) 'serviceType': serviceType,
          if (showNewOnly != null) 'showNewOnly': showNewOnly,
          'page': page,
          'limit': limit,
        },
        options: Options(
          headers: {
            'X-User-Id': providerId.toString(), // رأس مطلوب حسب الـ API
          },
        ),
      );

      final List<dynamic> data = response.data;
      return data.map((item) => ServiceRequest_Services.fromJson(item)).toList();
    } on DioException catch (e) {
      throw Exception('فشل في جلب الطلبات لمقدم الخدمة: ${e.message}');
    }
  }

  // قبول عرض من قبل العميل
  Future<void> acceptOffer({
    required int requestId,
    required int offerId,
  }) async {
    try {
      await _dio.put(
        '$_baseUrl/requests/$requestId/offers/$offerId/accept/',
      );
      // الـ API يعيد 200 OK بدون جسم، لذا لا نحتاج لإرجاع بيانات
    } on DioException catch (e) {
      throw Exception('فشل في قبول العرض: ${e.message}');
    }
  }

  // جلب قائمة فئات الخدمات
  Future<List<ServiceCategory>> getServiceCategories({
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/service-categories/',
        queryParameters: {
          'page': page,
          'limit': limit,
        },
      );

      final List<dynamic> data = response.data;
      return data.map((item) => ServiceCategory.fromJson(item)).toList();
    } on DioException catch (e) {
      throw Exception('فشل في جلب فئات الخدمات: ${e.message}');
    }
  }
}