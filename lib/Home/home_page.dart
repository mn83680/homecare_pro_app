import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homecare/Home/widgets/GetStartedSection.dart';
import 'package:homecare/Home/widgets/HeroSection.dart';
import 'package:homecare/Home/widgets/nav_bar_widget.dart';
import 'package:homecare/Home/widgets/testimonials_section.dart';

/// Cubit لإدارة حالة الصفحة
class MainScreenCubit extends Cubit<int> {
MainScreenCubit() : super(0);

void changeTab(int index) => emit(index);
}

/// MainScreen UI
class MainScreen extends StatelessWidget {
const MainScreen({super.key});



@override
Widget build(BuildContext context) {
  return BlocProvider(
    create: (_) => MainScreenCubit(),
    child: BlocBuilder<MainScreenCubit, int>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: const Color(0xFFF8F9FA),
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isTablet = constraints.maxWidth > 600;

                return Column(
                  children: [
                    /// --- Navigation Bar ثابت ---
                    NavBar(isTablet: isTablet),

                    /// --- المحتوى القابل للتمرير ---
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            /// --- Hero Section ---
                            HeroSection(isTablet: isTablet),

                            /// --- Featured Services ---
                            _buildFeaturedServices(isTablet),

                            /// --- How It Works ---
                            _buildHowItWorks(isTablet),

                            /// --- App Features ---
                            _buildAppFeatures(isTablet),

                            /// --- Testimonials ---
                            TestimonialsWidget(isTablet: isTablet),

                            GetStartedSection(),
                            /// --- Footer ---
                            _buildFooter(),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    ),
  );
}


/// FEATURED SERVICES
Widget _buildFeaturedServices(bool isTablet) {
final services = [
{"icon": Icons.plumbing, "title": "Plumbing", "desc": "Professional plumbing installation and repairs", "color": const Color(0xFF3B82F6)},
{"icon": Icons.electrical_services, "title": "Electrical", "desc": "Home electrical works and maintenance", "color": const Color(0xFFEF4444)},
{"icon": Icons.cleaning_services, "title": "Cleaning", "desc": "Comprehensive home cleaning services", "color": const Color(0xFF10B981)},
{"icon": Icons.format_paint, "title": "Painting", "desc": "Painting services with modern techniques", "color": const Color(0xFF8B5CF6)},
{"icon": Icons.yard, "title": "Gardening", "desc": "Make your garden lush and green", "color": const Color(0xFF059669)},
{"icon": Icons.construction, "title": "Carpentry", "desc": "Woodwork and carpentry services", "color": const Color(0xFFF59E0B)},
];

return Container(
padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
child: Column(
children: [
const Text(
"Featured Services",
style: TextStyle(
fontSize: 32,
fontWeight: FontWeight.bold,
color: Color(0xFF1F2937),
),
),
const SizedBox(height: 16),
const Text(
"Choose from a wide range of specialized home services",
style: TextStyle(
fontSize: 16,
color: Color(0xFF6B7280),
),
),
const SizedBox(height: 48),
  Container(

    constraints: const BoxConstraints(maxWidth: 1000),
    child: GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: services.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isTablet ? 3 : 2,
        mainAxisSpacing: 24,
        crossAxisSpacing: 24,
        childAspectRatio: isTablet ? 0.9 : 0.8, // 👈 اضبط نسبة العرض/الارتفاع
      ),
      itemBuilder: (context, index) {
        final s = services[index];
        return InkWell(
          onTap: () {
            // Navigator.push(
            //   context,
            //  // MaterialPageRoute(
            //     //builder: (context) => ServiceDetailsPage(service: s),
            //   ),
            // );
          },
          child:  Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: (s["color"] as Color).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    s["icon"] as IconData,
                    size: 32,
                    color: s["color"] as Color,
                  ),
                ),
                const SizedBox(height: 8),
                Text(

                  s["title"] as String,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                ),
               // const SizedBox(height: 1),
                Expanded( // 👈 نسمح للنص يتمدد داخل المساحة الثابتة
                  child: Text(
                    s["desc"] as String,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF6B7280),
                      height: 1.4,
                    ),
                  ),
                ),
                //const SizedBox(height: 12),
                // Align(
                //   alignment: Alignment.bottomCenter,
                //   child: TextButton(
                //     onPressed: () {},
                //     style: TextButton.styleFrom(
                //       foregroundColor: s["color"] as Color,
                //     ),
                //     child: const Text("Learn More"),
                //   ),
                // ),
              ],
            ),
          ),
        ),
        );
      },
    ),
  )
  ,


  ],
),
);
}

/// HOW IT WORKS
Widget _buildHowItWorks(bool isTablet) {
final steps = [
{"icon": Icons.request_page, "title": "Request Service", "desc": "Fill out the service request and provide details"},
{"icon": Icons.local_offer, "title": "Get Quotes", "desc": "Receive competitive offers from service providers"},
{"icon": Icons.schedule, "title": "Schedule Appointment", "desc": "Choose your preferred time and confirm the appointment"},
{"icon": Icons.done_all, "title": "Service Completed", "desc": "Relax while professionals complete your service"},
];

return Container(
padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
decoration: const BoxDecoration(
color: Color(0xFFF9FAFB),
),
child: Column(
children: [
const Text(
"How It Works",
style: TextStyle(
fontSize: 32,
fontWeight: FontWeight.bold,
color: Color(0xFF1F2937),
),
),
const SizedBox(height: 16),
const Text(
"Four simple steps to get the service you need",
style: TextStyle(
fontSize: 16,
color: Color(0xFF6B7280),
),
),
const SizedBox(height: 48),
Container(
constraints: const BoxConstraints(maxWidth: 1000),
child: Wrap(
alignment: WrapAlignment.center,
spacing: 32,
runSpacing: 32,
children: steps.asMap().entries.map((entry) {
final index = entry.key;
final s = entry.value;
return SizedBox(
width: isTablet ? 220 : 280,
child: Column(
children: [
Stack(
alignment: Alignment.center,
children: [
Container(
width: 120,
height: 80,
decoration: BoxDecoration(
gradient: const LinearGradient(
colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
),
shape: BoxShape.circle,
boxShadow: [
BoxShadow(
color: const Color(0xFF6366F1).withOpacity(0.3),
blurRadius: 200,
offset: const Offset(0, 8),
),
],
),
child: Icon(
s["icon"] as IconData,
color: Colors.white,
size: 32,
),
),
Positioned(
top: 0,
right: 0,
child: Container(
width: 24,
height: 24,
decoration: const BoxDecoration(
color: Colors.blueAccent,
shape: BoxShape.circle,
),
child: Center(
child: Text(
'${index + 1}',
style: const TextStyle(
color: Colors.white,
fontSize: 12,
fontWeight: FontWeight.bold,
),
),
),
),
),
],
),
const SizedBox(height: 24),
Text(
s["title"] as String,
style: const TextStyle(
fontSize: 20,
fontWeight: FontWeight.bold,
color: Color(0xFF1F2937),
),
),
const SizedBox(height: 12),
Text(
s["desc"] as String,
textAlign: TextAlign.center,
style: const TextStyle(
fontSize: 14,
color: Color(0xFF6B7280),
height: 1.5,
),
),
],
),
);
}).toList(),
),
),
],
),
);
}

/// APP FEATURES
Widget _buildAppFeatures(bool isTablet) {
return Container(
padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
child: Container(
constraints: const BoxConstraints(maxWidth: 1200),
child: Row(
children: [
if (isTablet) ...[
Expanded(
child: Container(
height: 400,
decoration: BoxDecoration(
gradient: const LinearGradient(
colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
),
borderRadius: BorderRadius.circular(20),
),
child: const Center(
child: Icon(
Icons.phone_android,
size: 120,
color: Colors.white54,
),
),
),
),
const SizedBox(width: 48),
],
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
const Text(
"App Features",
style: TextStyle(
fontSize: 32,
fontWeight: FontWeight.bold,
color: Color(0xFF1F2937),
),
),
const SizedBox(height: 24),
_featureItem(
Icons.star,
"Trusted Reviews",
"Read real customer reviews and choose the best",
),
_featureItem(
Icons.schedule,
"Instant Booking",
"Book services anytime, 24/7",
),
_featureItem(
Icons.payment,
"Secure Payment",
"Pay securely using multiple protected payment methods",
),
_featureItem(
Icons.support_agent,
"24/7 Support",
"Support team available to help you anytime",
),
],
),
),
],
),
),
);
}

Widget _featureItem(IconData icon, String title, String desc) {
return Padding(
padding: const EdgeInsets.only(bottom: 24),
child: Row(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Container(
padding: const EdgeInsets.all(8),
decoration: BoxDecoration(
color: const Color(0xFF6366F1).withOpacity(0.1),
borderRadius: BorderRadius.circular(8),
),
child: Icon(icon, color: const Color(0xFF6366F1), size: 30),
),
const SizedBox(width: 16),
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
title,
style: const TextStyle(
fontSize: 18,
fontWeight: FontWeight.bold,
color: Color(0xFF1F2937),
),
),
const SizedBox(height: 4),
Text(
desc,
style: const TextStyle(
fontSize: 14,
color: Color(0xFF6B7280),
height: 1.4,
),
),
],
),
),
],
),
);
}

/// TESTIMONIALS

/// FOOTER
Widget _buildFooter() {
return Container(
padding: const EdgeInsets.all(48),
decoration: const BoxDecoration(
gradient: LinearGradient(
colors: [Color(0xFF1F2937), Color(0xFF111827)],
),
),
child: Column(
children: [
Row(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Container(
width: 32,
height: 32,
decoration: BoxDecoration(
gradient: const LinearGradient(
colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
),
borderRadius: BorderRadius.circular(8),
),
child: const Icon(Icons.home_work, color: Colors.white, size: 20),
),
const SizedBox(width: 12),
const Text(
"HomeCarePro",
style: TextStyle(
fontSize: 24,
fontWeight: FontWeight.bold,
color: Colors.white,
),
),
],
),
const SizedBox(height: 16),
const Text(
"Your Trusted Home Services Platform",
style: TextStyle(
fontSize: 16,
color: Colors.white70,
),
),
const SizedBox(height: 32),
const Divider(color: Colors.white24),
const SizedBox(height: 24),
const Text(
"© 2025 HomeCarePro. All rights reserved.",
style: TextStyle(
fontSize: 14,
color: Colors.white54,
),
),
],
),
);
}
}
