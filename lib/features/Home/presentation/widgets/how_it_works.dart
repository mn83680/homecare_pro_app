import 'package:flutter/material.dart';

class HowItWorks extends StatelessWidget {
  final bool isTablet;
  const HowItWorks({super.key, required this.isTablet});

  @override
  Widget build(BuildContext context) {
    final steps = [
      {
        "icon": Icons.request_page,
        "title": "Request Service",
        "desc": "Fill out the service request and provide details"
      },
      {
        "icon": Icons.local_offer,
        "title": "Get Quotes",
        "desc": "Receive competitive offers from service providers"
      },
      {
        "icon": Icons.schedule,
        "title": "Schedule Appointment",
        "desc": "Choose your preferred time and confirm the appointment"
      },
      {
        "icon": Icons.done_all,
        "title": "Service Completed",
        "desc": "Relax while professionals complete your service"
      },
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
              children: steps
                  .asMap()
                  .entries
                  .map((entry) {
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
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                              ),
                              shape: BoxShape.circle,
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
}
