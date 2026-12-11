import 'package:booknest_exam/constant/api_endpoints.dart';
import 'package:booknest_exam/controller/auth_controller.dart';
import 'package:booknest_exam/model/user_model.dart';
import 'package:booknest_exam/service/api_service.dart';
import 'package:booknest_exam/view/nav_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final ApiService api = Get.find();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  var emailError = ''.obs;
  var passwordError = ''.obs;
  var obscurePassword = true.obs;
  var isLoading = false.obs;

  void changeObscure() {
    obscurePassword.value = !obscurePassword.value;
  }

  bool validate() {
    final email = emailController.text.trim();
    emailError.value = '';
    passwordError.value = '';

    if (email.isEmpty) {
      emailError.value = 'Email is required';
    } else if (!GetUtils.isEmail(email)) {
      emailError.value = 'Enter a valid email address';
    }
    if (passwordController.text.isEmpty) {
      passwordError.value = 'Password is required';
    }

    return emailError.value.isEmpty && passwordError.value.isEmpty;
  }

  Future<void> login() async {
    if (isLoading.value || !validate()) return;
    isLoading.value = true;
    try {
      final data = await api.post(
        ApiEndpoints.login,
        auth: false,
        body: {
          'email': emailController.text.trim(),
          'password': passwordController.text,
        },
      );
      AuthController.startSession(
        data['accessToken'],
        UserModel.fromJson(data['user']),
      );
      Get.offAll(() => NavView());
    } on ApiException catch (e) {
      Get.snackbar('Error', e.message);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
