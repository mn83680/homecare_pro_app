import 'package:flutter/material.dart';

class FooterWidget extends StatelessWidget {
  const FooterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // نفس كود الفوتر من الصفحة السابقة
    return Container(
      color: const Color(0xFF2C3E50),
      padding: const EdgeInsets.all(30.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text('HomeCare Pro',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Text(
            'Connecting homeowners with trusted service\nproviders for all your home care needs.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 20),
          // يمكنك إضافة أيقونات التواصل الاجتماعي هنا إذا أردت
          const Divider(color: Colors.grey),
          const SizedBox(height: 10),
          const Text('© 2025 HomeCare Pro. All Rights Reserved.',
              style: TextStyle(color: Colors.grey)),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
                  onPressed: () {},
                  child: const Text('Privacy Policy',
                      style: TextStyle(color: Colors.white70))),
              const Text('|', style: TextStyle(color: Colors.white70)),
              TextButton(
                  onPressed: () {},
                  child: const Text('Terms of Service',
                      style: TextStyle(color: Colors.white70))),
            ],
          )
        ],
      ),
    );
  }
}