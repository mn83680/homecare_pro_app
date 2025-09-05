import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homecare/features/Home/presentation/widgets/app_features.dart';
import 'package:homecare/features/Home/presentation/widgets/featured_services.dart';
import 'package:homecare/features/Home/presentation/widgets/how_it_works.dart';

import '../../cubit/main_screen_cubit.dart';
import '../../cubit/main_screen_state.dart';

import '../../widgets/GetStartedSection.dart';
import '../../widgets/HeroSection.dart';
import '../../widgets/footer_widget.dart';
import '../../widgets/nav_bar_widget.dart';
import '../../widgets/testimonials_section.dart';
import '../../widgets/top_rate.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MainScreenCubit(),
      child: BlocBuilder<MainScreenCubit, MainScreenState>(
        builder: (context, state) {
          return Scaffold(
            backgroundColor: const Color(0xFFF8F9FA),
            body: SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isTablet = constraints.maxWidth > 600;

                  return Column(
                    children: [
                      NavBar(isTablet: isTablet),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              HeroSection(isTablet: isTablet),
                              FeaturedServices(isTablet: isTablet),
                              HowItWorks(isTablet: isTablet),
                              AppFeatures(isTablet: isTablet),
                              TopRatedProvidersWidget(isTablet: isTablet),
                              const SizedBox(height: 20),
                              TestimonialsWidget(isTablet: isTablet),
                              const GetStartedSection(),
                              const FooterSection(),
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
}
