import 'package:booknest_exam/constant/app_assets.dart';
import 'package:booknest_exam/constant/app_colors.dart';
import 'package:booknest_exam/controller/splash_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});

  final SplashController controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              const Spacer(flex: 3),
              Image.asset(AppAssets.logo, width: 96, height: 96),
              const SizedBox(height: 16),
              const Text.rich(
                TextSpan(
                  text: 'Book',
                  children: [
                    TextSpan(
                      text: 'Nest',
                      style: TextStyle(color: AppColors.primary),
                    ),
                  ],
                ),
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              const Text(
                'Discover Your Next Read',
                style: TextStyle(fontSize: 15, color: AppColors.textMuted),
              ),
              const Spacer(flex: 2),
              const SizedBox(
                height: 150,
                child: Center(child: CircularProgressIndicator()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
