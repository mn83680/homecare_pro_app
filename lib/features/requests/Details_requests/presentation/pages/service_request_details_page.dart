import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart'; // تأكد من وجود هذه المكتبة

// --- Cubit & State ---
import '../../cubit/RequestDetailsCubit.dart';
import '../../cubit/RequestDetailsState.dart';

// --- UI Sections ---
import '../widgets/details_sections.dart';

// --- Ratings Feature ---
import '../../../../ratings/cubit/rating_cubit.dart';
import '../../../../ratings/data/repositories/rating_repository_impl.dart';
import '../../../../ratings/data/datasources/rating_remote_data_source.dart';
import '../../../../ratings/presentation/wedgits/RatingDialogWidget.dart';
import '../../../../ratings/data/models/review_model.dart';

// --- Core ---
import '../../../../../core/local_storage_service.dart';

class ServiceRequestDetailsPage extends StatefulWidget {
  final int requestId;

  const ServiceRequestDetailsPage({super.key, required this.requestId});

  @override
  State<ServiceRequestDetailsPage> createState() => _ServiceRequestDetailsPageState();
}

class _ServiceRequestDetailsPageState extends State<ServiceRequestDetailsPage> {
  @override
  void initState() {
    super.initState();
    // جلب تفاصيل الطلب عند فتح الصفحة
    context.read<RequestDetailsCubit>().fetchRequestDetails(widget.requestId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        title: const Text('Request Details'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: BlocBuilder<RequestDetailsCubit, RequestDetailsState>(
        builder: (context, state) {
          if (state is RequestDetailsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is RequestDetailsError) {
            return Center(child: Text('Error: ${state.message}'));
          } else if (state is RequestDetailsLoaded) {
            final request = state.requestDetails;

            // ✅ هنا نقوم بتوفير RatingCubit مخصص لهذا الجزء من الشاشة
            return BlocProvider(
              create: (context) => RatingCubit(
                repository: RatingRepositoryImpl(
                  remoteDataSource: RatingRemoteDataSourceImpl(),
                ),
              ), // سيتم استدعاء fetchReviews لاحقاً بعد التأكد من ID العميل

              child: _buildDetailsContent(request),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildDetailsContent(dynamic request) {
    // نستخدم FutureBuilder لجلب ID العميل قبل محاولة جلب التقييمات
    return FutureBuilder<String?>(
      future: LocalStorageService().getUserId(),
      builder: (context, snapshot) {
        // إذا لم يتم تحميل الـ ID بعد، نعرض المحتوى الأساسي فقط مؤقتاً
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final int myCustomerId = int.tryParse(snapshot.data ?? '0') ?? 0;
        final ratingCubit = context.read<RatingCubit>();

        // نقوم بجلب التقييمات مرة واحدة عند بناء الـ Widget
        // (نستخدم addPostFrameCallback لضمان عدم استدعاء الـ state أثناء البناء)
        WidgetsBinding.instance.addPostFrameCallback((_) {
          // نتأكد أننا لم نجلب البيانات مسبقاً لتجنب التكرار
          if (ratingCubit.state is RatingInitial) {
            ratingCubit.fetchReviews(
              providerId: request.matchedProviderId ?? 0,
              myRequestId: request.id,
              myCustomerId: myCustomerId,
            );
          }
        });

        return BlocConsumer<RatingCubit, RatingState>(
          listener: (context, state) {
            if (state is RatingOperationSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.message), backgroundColor: Colors.green)
              );
              // إعادة تحديث القائمة بعد أي عملية ناجحة
              ratingCubit.fetchReviews(
                  providerId: request.matchedProviderId ?? 0,
                  myRequestId: request.id,
                  myCustomerId: myCustomerId
              );
            } else if (state is RatingError) {
              // تجاهل أخطاء الجلب في الـ SnackBar لتجنب الإزعاج، اظهرها فقط في العمليات
              if (!state.message.contains('fetch')) {
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(state.message), backgroundColor: Colors.red)
                );
              }
            }
          },
          builder: (context, ratingState) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. الأقسام الأساسية للطلب
                  ServiceDetailsSection(request: request),
                  const SizedBox(height: 16),
                  PricingDetailsSection(request: request),

                  const SizedBox(height: 16),
                  if (request.additionalInfo != null && request.additionalInfo!.isNotEmpty)
                    AdditionalNotesSection(request: request),

                  const Divider(height: 40),

                  // 2. قسم التقييمات
                  const Text("Reviews", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),

                  if (ratingState is RatingLoading)
                    const Center(child: Padding(
                      padding: EdgeInsets.all(20.0),
                      child: CircularProgressIndicator(),
                    )),

                  if (ratingState is RatingListLoaded) ...[
                    // أ. بطاقة تقييمي (أو زر التقييم)
                    if (ratingState.myReview != null)
                      _buildMyReviewCard(context, ratingState.myReview!, request, myCustomerId)
                    else if (_isCompleted(request.status))
                      _buildRateButton(context, request, myCustomerId),

                    const SizedBox(height: 20),

                    // ب. تقييمات الآخرين
                    if (ratingState.otherReviews.isEmpty)
                      const Text("No other reviews yet.", style: TextStyle(color: Colors.grey)),
                    ...ratingState.otherReviews.map((r) => _buildReviewItem(r)),
                  ],

                  const SizedBox(height: 30),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // --- Widgets ---

  // زر "قيم المزود" (يظهر إذا لم تقم بالتقييم بعد)
  Widget _buildRateButton(BuildContext context, dynamic request, int customerId) {
    if (request.matchedProviderId == null) return const SizedBox();

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        icon: const Icon(Icons.star_rate_rounded, color: Colors.white),
        label: const Text(
          'Rate Provider',
          style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.amber[700],
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: () {
          if (customerId == 0) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please login to rate")));
            return;
          }
          showDialog(
            context: context,
            builder: (_) => BlocProvider.value(
              value: context.read<RatingCubit>(), // تمرير نفس الكيوبت الحالي
              child: RatingDialogWidget(
                requestId: request.id,
                providerId: request.matchedProviderId!,
                customerId: customerId,
              ),
            ),
          );
        },
      ),
    );
  }

  // بطاقة "تقييمي" (تظهر إذا قمت بالتقييم سابقاً)
  Widget _buildMyReviewCard(BuildContext context, ReviewModel review, dynamic request, int customerId) {
    return Card(
      color: Colors.blue[50], // تمييز للتقييم الخاص
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: Colors.blue.shade100)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Your Review", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue, fontSize: 16)),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, size: 20, color: Colors.orange),
                      tooltip: 'Edit Review',
                      onPressed: () => showDialog(
                        context: context,
                        builder: (_) => BlocProvider.value(
                          value: context.read<RatingCubit>(),
                          child: RatingDialogWidget(
                            requestId: request.id,
                            providerId: request.matchedProviderId!,
                            customerId: customerId,
                            existingReview: review, // وضع التعديل
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, size: 20, color: Colors.red),
                      tooltip: 'Delete Review',
                      onPressed: () {
                        // تأكيد الحذف
                        showDialog(context: context, builder: (ctx) => AlertDialog(
                          title: const Text("Delete Review?"),
                          content: const Text("Are you sure you want to delete your review?"),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Cancel")),
                            TextButton(onPressed: () {
                              Navigator.pop(ctx);
                              context.read<RatingCubit>().deleteReview(review.id!);
                            }, child: const Text("Delete", style: TextStyle(color: Colors.red))),
                          ],
                        ));
                      },
                    ),
                  ],
                ),
              ],
            ),
            RatingBarIndicator(
              rating: review.rating.toDouble(),
              itemBuilder: (context, index) => const Icon(Icons.star, color: Colors.amber),
              itemCount: 5,
              itemSize: 24.0,
            ),
            const SizedBox(height: 8),
            Text(review.reviewText, style: const TextStyle(fontSize: 15)),
          ],
        ),
      ),
    );
  }

  // عنصر في قائمة تقييمات الآخرين
  Widget _buildReviewItem(ReviewModel review) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Color(0xFFF0F0F0),
                  radius: 16,
                  child: Icon(Icons.person, size: 20, color: Colors.grey),
                ),
                const SizedBox(width: 8),
                Text("Customer #${review.customerId}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.grey)),
                const Spacer(),
                if (review.createdAt != null)
                  Text(
                      review.createdAt!.split('T').first,
                      style: const TextStyle(fontSize: 12, color: Colors.grey)
                  ),
              ],
            ),
            const SizedBox(height: 8),
            RatingBarIndicator(
              rating: review.rating.toDouble(),
              itemBuilder: (context, index) => const Icon(Icons.star, color: Colors.amber),
              itemCount: 5,
              itemSize: 16.0,
            ),
            const SizedBox(height: 6),
            Text(review.reviewText),
          ],
        ),
      ),
    );
  }

  bool _isCompleted(String status) {
    final s = status.toLowerCase();
    return s == 'completed' || s == 'done' || s == 'finished';
  }
}