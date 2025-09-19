import '../data/models/service_model.dart';
import 'package:flutter/material.dart';
import '../../Home/widgets/footer_widget.dart';
import '../../Home/widgets/nav_bar_widget.dart';
import '../../Home/widgets/service_card_widget.dart';
import 'ServiceRequestsPage.dart';
import 'ServicesPage1.dart';

class ServicesPage extends StatelessWidget {
  ServicesPage({super.key});

  final List<Service> services = [
    Service(
      icon: Icons.water_drop_outlined,
      title: 'Plumbing Service',
      description: 'Expert plumbing solutions for leaks, installations, and repairs. We ensure your pipes are perfect.',
      price: '\$50/hr',
      rating: 4.5,
    ),
    Service(
      icon: Icons.format_paint_outlined,
      title: 'Painting',
      description: 'Professional interior and exterior painting services to bring new life to your space.',
      price: '\$40/hr',
      rating: 5.0,
    ),
    Service(
      icon: Icons.grass_outlined,
      title: 'Gardening Services',
      description: 'Complete gardening and landscaping services, from lawn mowing to garden design.',
      price: '\$45/hr',
      rating: 4.0,
    ),
    Service(
      icon: Icons.cleaning_services_outlined,
      title: 'Home Cleaning',
      description: 'Thorough and reliable home cleaning services tailored to your needs. Weekly, bi-weekly, or one-time.',
      price: '\$35/hr',
      rating: 4.8,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width > 600;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea( // ✅ إضافة Safe Area هنا
        child: Column(
          children: [
            // ✅ الـ NavBar ثابت في الأعلى
            NavBar(isTablet: isTablet),

            // ✅ المحتوى القابل للتمرير
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // محتوى الـ AppBar السابق
                    Container(
                      padding: EdgeInsets.all(isTablet ? 64 : 24), // ✅ تطبيق padding ديناميكي
                      height: 200,
                      decoration: const BoxDecoration( // ✅ إضافة التدرج اللوني
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFF6366F1),
                            Color(0xFF8B5CF9),
                          ],
                        ),
                      ),
                      child: const Stack(
                        children: [
                          Positioned(
                            bottom: 80,
                            left: 16,
                            child: Text(
                              'Our Services',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 20,
                            left: 16,
                            right: 16,
                            child: Text(
                              'Discover our comprehensive range of home care services designed to meet your needs',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.normal,
                              ),
                              softWrap: true,
                              maxLines: 4,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // قسم "How We Can Help"
                    Container(
                      color: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'How We Can Help',
                            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 10),
                          Text(
                            'We offer a wide range of home care services to meet your needs. Our team of trusted professionals is dedicated to providing top-quality work and exceptional customer service.',
                            style: TextStyle(fontSize: 16, color: Colors.black54, height: 1.5),
                          ),
                        ],
                      ),
                    ),

                    // قائمة الخدمات
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: services.length,
                      itemBuilder: (context, index) {
                        return ServiceCard(service: services[index]);
                      },
                    ),

                    // بطاقة التواصل
                    Container(
                      margin: const EdgeInsets.all(16.0),
                      padding: const EdgeInsets.all(24.0),
                      decoration: BoxDecoration(
                          color: Colors.blue[50],
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.blue.shade100)
                      ),
                      child: Column(
                        children: [
                          const Text(
                            "Can't find what you are looking for?",
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            "Contact us for a custom quote or for any other inquiries. We are here to help!",
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.black54),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) =>   DevDashboardPage()),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                            ),
                            child: const Text('Contact Us'),
                          )
                        ],
                      ),
                    ),

                    // الفوتر
                     FooterSection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}