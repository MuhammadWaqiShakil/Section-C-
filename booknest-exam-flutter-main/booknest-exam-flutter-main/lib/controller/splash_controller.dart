import 'package:booknest_exam/view/login_screen.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    openLogin();
  }

  Future<void> openLogin() async {
    await Future.delayed(const Duration(seconds: 2));
    Get.offAll(() => LoginScreen());
  }
}
