import 'package:flutter/material.dart';

class HeroSection extends StatelessWidget {
  final bool isTablet;

  const HeroSection({Key? key, required this.isTablet}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(isTablet ? 64 : 24),
      decoration: BoxDecoration(
        image: const DecorationImage(
          image: AssetImage("assets/images/hero.png"), // ضع الصورة هنا
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.circular(0),
      ),
      child: Container(
        color: Colors.black.withOpacity(0.5), // Overlay شفاف عشان النص يكون مقروء
        padding: EdgeInsets.all(isTablet ? 64 : 24),
        child: Column(
          children: [
            Container(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Column(
                children: [
                  const Text(
                    "Home Services Made Easy",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 30,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "Discover trusted professionals and service providers for your home maintenance needs",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white70,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(50),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 20,
                          offset: Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const Expanded(
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: "What services do you need?",
                                border: InputBorder.none,
                                hintStyle: TextStyle(color: Color(0xFF9CA3AF)),
                              ),
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.search, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
