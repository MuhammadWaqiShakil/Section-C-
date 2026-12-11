import 'package:booknest_exam/model/user_model.dart';
import 'package:booknest_exam/service/api_service.dart';
import 'package:booknest_exam/view/login_screen.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  static Rxn<UserModel> currentUser = Rxn<UserModel>();

  static void startSession(String token, UserModel user) {
    Get.find<ApiService>().token = token;
    currentUser.value = user;
  }

  static void logout() {
    Get.find<ApiService>().token = null;
    currentUser.value = null;
    Get.offAll(() => LoginScreen());
  }
}
