// lib/features/auth/presentation/widgets/nav_bar.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homecare/features/auth/cubit/auth_cubit.dart';
import 'package:homecare/features/home/presentation/pages/home_page.dart';
import '../../account_settings/presentation/pages/account_settings_page.dart';
import '../../login/presentaion/screen/login_screen.dart';
import '../../notifications/presentation/notifications_screen.dart';
import '../../registration/presentation/register_page.dart';
import '../../requests/my_requests/presentation/screens/my_requests_screen.dart';
import '../../requests/new_request/presentation/pages/new_request_page.dart';

class NavBar extends StatelessWidget {
  final bool isTablet;

  const NavBar({super.key, required this.isTablet});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: isTablet ? 48 : 16, vertical: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x1A000000),
            offset: Offset(0, 2),
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // ✅ اللوجو والنص
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/');
            },
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x336366F1),
                        blurRadius: 10,
                        offset: Offset(2, 4),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.home_work, color: Colors.white, size: 20),
                ),
                const SizedBox(width: 12),
                const Text(
                  "HomeCarePro",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1F2937),
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),

          // ✅ عناصر الناف بار
          Row(
            children: [
              if (isTablet) ...[
                _navItem("Home", true),
                const SizedBox(width: 24),
                _navItem("Services", false),
                const SizedBox(width: 24),
                _navItem("About", false),
                const SizedBox(width: 32),
              ],

              // ✅ BlocBuilder للتغيير بناءً على حالة المستخدم
              BlocBuilder<AuthCubit, AuthState>(
                builder: (context, state) {
                  return PopupMenuButton<String>(
                    color: Colors.white,
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    icon: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.menu, color: Color(0xFF4F46E5), size: 22),
                    ),
                    onSelected: (value) {
                      if (value == 'login') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => LoginPage()),
                        );
                      } else if (value == 'register') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => RegisterPage()),
                        );
                      } else if (value == 'home') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => MainScreen()),
                        );
                      } else if (value == 'Profil') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => AccountSettingsPage()),
                        );
                      } else if (value == 'MyRequestsScreen') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => MyRequestsScreen()),
                        );
                      } else if (value == 'NewRequests') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => NewRequestPage()),
                        );
                      } else if (value == 'logout') {
                        // ✅ استدعاء دالة unauthenticate عند الضغط على زر logout
                        context.read<AuthCubit>().unauthenticate();
                      }else if (value == 'bell') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => NotificationsScreen()),
                        );
                      }

                    },
                    itemBuilder: (BuildContext context) {
                      if (state is AuthAuthenticated) {
                        // ✅ الحالة: المستخدم مسجل دخول
                        return [
                          _menuItem(Icons.notifications_active, "Bell", "bell"),
                          _menuItem(Icons.home, "Home", "home"),
                          _menuItem(Icons.build, "Services", "services"),
                          _menuItem(Icons.person, "Profil", "Profil"),
                          _menuItem(Icons.filter_list_sharp, "My Requests", "MyRequestsScreen"),
                          _menuItem(Icons.library_add_sharp, "New Request", "NewRequests"),
                          _menuItem(Icons.logout, "Logout", "logout"),


                        ];
                      } else {
                        // ✅ الحالة: المستخدم زائر
                        return [
                          _menuItem(Icons.home, "Home", "home"),
                          _menuItem(Icons.build, "Services", "services"),
                          _menuItem(Icons.info, "About", "about"),
                          _menuItem(Icons.login, "Login", "login"),
                          _menuItem(Icons.app_registration_rounded, "get started", "register"),
                        ];
                      }
                    },
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// ✅ عنصر داخل الـ PopupMenu
  PopupMenuItem<String> _menuItem(IconData icon, String title, String value) {
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF4F46E5)),
          const SizedBox(width: 18),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF1F2937),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  /// ✅ عنصر الناف بار الرئيسي
  Widget _navItem(String title, bool isActive) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 16,
        fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
        color: isActive ? const Color(0xFF4F46E5) : const Color(0xFF6B7280),
      ),
    );
  }
}