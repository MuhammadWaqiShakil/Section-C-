import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:booknest_exam/app/app_theme.dart';
import 'package:booknest_exam/controller/auth_controller.dart';
import 'package:booknest_exam/service/api_service.dart';
import 'package:booknest_exam/view/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  initDependencies();
  runApp(const BookNestApp());
}

void initDependencies({ApiService? api}) {
  Get.put<ApiService>(api ?? ApiService(), permanent: true);
  Get.put(AuthController(), permanent: true);
}

class BookNestApp extends StatelessWidget {
  const BookNestApp({super.key, this.theme});

  final ThemeData? theme;

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'BookNest',
      debugShowCheckedModeBanner: false,
      theme: theme ?? AppTheme.lightTheme,
      home: SplashScreen(),
    );
  }
}
