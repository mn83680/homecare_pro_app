class RegisterServiceProviderModel {
  final String email;
  final String password;
  final String firstName;
  final String lastName;
  final String phone;
  final String city;
  final String region;
  final String companyName; // ✅ حقل جديد

  final String? payment; // 💰 اختياري
  final bool? active; // ✅ حالة الحساب

  final List<String> serviceCategories;
  final List<String> serviceRegions;
  final String employeeCount;
  final String bio;
  final List<String> availability;
  final String yearsInBusiness;

  RegisterServiceProviderModel({
    required this.email,
    required this.password,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.city,
    required this.region,
    required this.companyName, // ✅ إضافة إلى الكونستركتور
    this.payment = "0.00", // default
    this.active = true,    // default
    required this.serviceCategories,
    required this.serviceRegions,
    required this.employeeCount,
    required this.bio,
    required this.availability,
    required this.yearsInBusiness,
  });

  /// تحويل إلى JSON
  Map<String, dynamic> toJson() => {
    "email": email,
    "password": password,
    "firstName": firstName,
    "lastName": lastName,
    "phone": phone,
    "city": city,
    "region": region,
    "companyName": companyName, // ✅ إضافة إلى JSON
    "payment": payment,
    "active": active,
    "serviceCategories": serviceCategories,
    "serviceRegions": serviceRegions,
    "employeeCount": employeeCount,
    "bio": bio,
    "availability": availability,
    "yearsInBusiness": yearsInBusiness,
  };

  /// ✅ التحقق من صحة البيانات
  List<String> validate() {
    final errors = <String>[];

    if (email.isEmpty ||
        !RegExp(r"^[^\s@]+@[^\s@]+\.[^\s@]+$").hasMatch(email)) {
      errors.add("البريد الإلكتروني غير صالح");
    }
    if (password.isEmpty || password.length < 6) {
      errors.add("كلمة المرور يجب أن تكون 6 أحرف على الأقل");
    }
    if (firstName.isEmpty) errors.add("الاسم الأول مطلوب");
    if (lastName.isEmpty) errors.add("الاسم الأخير مطلوب");
    if (phone.isEmpty) errors.add("رقم الهاتف مطلوب");
    if (city.isEmpty) errors.add("المدينة مطلوبة");
    if (region.isEmpty) errors.add("المنطقة مطلوبة");
    if (companyName.isEmpty) errors.add("اسم الشركة مطلوب"); // ✅ تحقق من الحقل الجديد
    if (employeeCount.isEmpty) errors.add("عدد الموظفين مطلوب");
    if (bio.isEmpty) errors.add("السيرة الذاتية مطلوبة");
    if (yearsInBusiness.isEmpty) errors.add("عدد سنوات الخبرة مطلوب");
    if (serviceCategories.isEmpty) errors.add("اختر فئة خدمة واحدة على الأقل");
    if (serviceRegions.isEmpty) errors.add("اختر منطقة خدمة واحدة على الأقل");
    if (availability.isEmpty) errors.add("حدد مواعيد التوفر");

    return errors;
  }
}
