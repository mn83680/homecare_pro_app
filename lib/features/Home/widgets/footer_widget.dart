import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF111827),
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // === القسم العلوي (2 أعمدة) ===
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // === العمود الأول (Brand + Social) ===
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: "HomeCare",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text: " Pro",
                            style: TextStyle(
                              color: Color(0xFF6366F1),
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Connecting homeowners with trusted service providers for all your home care needs.",
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: const [
                        Icon(FontAwesomeIcons.facebook, color: Colors.white),
                        SizedBox(width: 12),
                        Icon(FontAwesomeIcons.twitter, color: Colors.white),
                        SizedBox(width: 12),
                        Icon(FontAwesomeIcons.instagram, color: Colors.white),
                        SizedBox(width: 12),
                        Icon(FontAwesomeIcons.linkedin, color: Colors.white),
                      ],
                    )
                  ],
                ),
              ),

              const SizedBox(width: 32),

              // === العمود الثاني (Quick Links) ===
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    SectionTitle(title: "Quick Links"),
                    FooterLink(text: "Home"),
                    FooterLink(text: "Services"),
                    FooterLink(text: "Providers"),
                    FooterLink(text: "About Us"),
                    FooterLink(text: "Contact"),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 40),

          // === القسم السفلي (2 أعمدة) ===
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // === العمود الأول (Services) ===
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    SectionTitle(title: "Services"),
                    FooterLink(text: "Plumbing"),
                    FooterLink(text: "Electrical"),
                    FooterLink(text: "Cleaning"),
                    FooterLink(text: "Painting"),
                    FooterLink(text: "Gardening"),
                  ],
                ),
              ),

              const SizedBox(width: 32),

              // === العمود الثاني (Contact Us) ===
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    SectionTitle(title: "Contact Us"),
                    ContactRow(
                      icon: Icons.location_on,
                      text: "123 Main Street, New York, NY 10001",
                    ),
                    ContactRow(
                      icon: Icons.phone,
                      text: "(123) 456-7890",
                    ),
                    ContactRow(
                      icon: Icons.email,
                      text: "info@homecarepro.com",
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 40),
          const Divider(color: Colors.white24),

          // === القسم النهائي (حقوق النشر + روابط ثانوية) ===
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "© 2025 HomeCare Pro. All Rights Reserved.",
                  style: TextStyle(color: Colors.white54, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// === Widget للعناوين الفرعية ===
class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }
}

// === Widget للروابط ===
class FooterLink extends StatelessWidget {
  final String text;
  const FooterLink({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white70, fontSize: 14),
      ),
    );
  }
}

// === Widget للـ Contact ===
class ContactRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const ContactRow({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white70, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
