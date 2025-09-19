import 'package:flutter/material.dart';
import 'package:homecare/features/services/presentation/widgets/AllOffersWidget.dart';
import 'package:homecare/features/services/presentation/widgets/CustomerOffersWidget.dart';
import 'package:homecare/features/services/presentation/widgets/ProviderRequestsWidget.dart';
import 'package:homecare/features/services/presentation/widgets/ServiceCategoriesWidget.dart';



// نموذج لتعريف كل قسم في لوحة التحكم
class SectionItem {
  final IconData icon;
  final String title;
  final String description;
  final Color startColor;
  final Color endColor;
  final WidgetBuilder pageBuilder;

  SectionItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.startColor,
    required this.endColor,
    required this.pageBuilder,
  });
}

class DevDashboardPage extends StatelessWidget {
  DevDashboardPage({super.key});

  // ✅ الأقسام الأساسية للوحة
  final List<SectionItem> _sections = [
    // قسم طلبات الخدمة (للعملاء) + العروض
    SectionItem(
      icon: Icons.monetization_on_outlined,
      title: 'إدارة العروض',
      description: 'عرض العروض المقدمة على طلباتك وقبولها.',
      startColor: const Color(0xFF4CAF50),
      endColor: const Color(0xFF8BC34A),
      pageBuilder: (context) => Scaffold(
        appBar: AppBar(title: const Text('عروض العملاء')),
        body: const CustomerOffersWidget(),
      ),
    ),

    // قسم طلبات مقدم الخدمة
    SectionItem(
      icon: Icons.work_outline,
      title: 'واجهة مقدم الخدمة',
      description: 'عرض الطلبات المتاحة وتقديم عروض أسعار.',
      startColor: const Color(0xFF9F78FF),
      endColor: const Color(0xFF5A3BC7),
      pageBuilder: (context) => Scaffold(
        appBar: AppBar(title: const Text('طلبات مقدم الخدمة')),
        body: const ProviderRequestsWidget(providerId: 1),
      ),
    ),

    // قسم فئات الخدمات (للمسؤول)
    SectionItem(
      icon: Icons.category_outlined,
      title: 'إدارة فئات الخدمات',
      description: 'عرض وإضافة فئات الخدمات (للمسؤول فقط).',
      startColor: const Color(0xFFFF9800),
      endColor: const Color(0xFFF44336),
      pageBuilder: (context) => Scaffold(
        appBar: AppBar(title: const Text('فئات الخدمات')),
        body: const ServiceCategoriesWidget(),
      ),
    ),

    // قسم جميع العروض (للمسؤول)
    SectionItem(
      icon: Icons.local_offer_outlined,
      title: 'جميع العروض',
      description: 'إدارة جميع العروض (للمسؤول فقط).',
      startColor: const Color(0xFF007ADF),
      endColor: const Color(0xFF00ECBC),
      pageBuilder: (context) => Scaffold(
        appBar: AppBar(title: const Text('جميع العروض')),
        body: const AllOffersWidget(),
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width > 600;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _buildHeader()),

          SliverPadding(
            padding: const EdgeInsets.all(24.0),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isTablet ? 3 : 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                childAspectRatio: 0.9,
              ),
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final item = _sections[index];
                  return _buildSectionCard(context, item);
                },
                childCount: _sections.length,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: const [
          Text(
            'لوحة تحكم المطور',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1D2A3A),
            ),
          ),
          SizedBox(height: 8),
          Text(
            'اختر قسمًا للبدء في الاختبار والإدارة.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.black54),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard(BuildContext context, SectionItem item) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: item.pageBuilder),
          );
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [item.startColor, item.endColor],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: item.startColor.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(item.icon, size: 40, color: Colors.white.withOpacity(0.9)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item.description,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white.withOpacity(0.8),
                        height: 1.4,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
