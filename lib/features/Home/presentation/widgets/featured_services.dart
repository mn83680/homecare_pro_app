import 'package:flutter/material.dart';

class FeaturedServices extends StatelessWidget {
  final bool isTablet;
  const FeaturedServices({super.key, required this.isTablet});

  @override
  Widget build(BuildContext context) {
    final services = [
      {
        "icon": Icons.plumbing,
        "title": "Plumbing",
        "desc": "Professional plumbing installation and repairs",
        "color": const Color(0xFF3B82F6)
      },
      {
        "icon": Icons.electrical_services,
        "title": "Electrical",
        "desc": "Home electrical works and maintenance",
        "color": const Color(0xFFEF4444)
      },
      {
        "icon": Icons.cleaning_services,
        "title": "Cleaning",
        "desc": "Comprehensive home cleaning services",
        "color": const Color(0xFF10B981)
      },
      {
        "icon": Icons.format_paint,
        "title": "Painting",
        "desc": "Painting services with modern techniques",
        "color": const Color(0xFF8B5CF6)
      },
      {
        "icon": Icons.yard,
        "title": "Gardening",
        "desc": "Make your garden lush and green",
        "color": const Color(0xFF059669)
      },
      {
        "icon": Icons.construction,
        "title": "Carpentry",
        "desc": "Woodwork and carpentry services",
        "color": const Color(0xFFF59E0B)
      },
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
                childAspectRatio: isTablet ? 0.9 : 0.8,
              ),
              itemBuilder: (context, index) {
                final s = services[index];
                return Container(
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
                        Expanded(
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
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
