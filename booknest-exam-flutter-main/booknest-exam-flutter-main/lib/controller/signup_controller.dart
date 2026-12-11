import 'package:booknest_exam/constant/api_endpoints.dart';
import 'package:booknest_exam/service/api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupController extends GetxController {
  final ApiService api = Get.find();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  var nameError = ''.obs;
  var emailError = ''.obs;
  var passwordError = ''.obs;
  var confirmError = ''.obs;
  var obscurePassword = true.obs;
  var obscureConfirm = true.obs;
  var isLoading = false.obs;

  void changeObscure() {
    obscurePassword.value = !obscurePassword.value;
  }

  void changeObscureConfirm() {
    obscureConfirm.value = !obscureConfirm.value;
  }

  bool validate() {
    final email = emailController.text.trim();
    final password = passwordController.text;
    final confirm = confirmController.text;
    nameError.value = '';
    emailError.value = '';
    passwordError.value = '';
    confirmError.value = '';

    if (nameController.text.trim().isEmpty) {
      nameError.value = 'Full name is required';
    }
    if (email.isEmpty) {
      emailError.value = 'Email is required';
    } else if (!GetUtils.isEmail(email)) {
      emailError.value = 'Enter a valid email address';
    }
    if (password.isEmpty) {
      passwordError.value = 'Password is required';
    } else if (password.length < 6) {
      passwordError.value = 'Password must be at least 6 characters';
    }
    if (confirm.isEmpty) {
      confirmError.value = 'Please confirm your password';
    } else if (confirm != password) {
      confirmError.value = 'Passwords do not match';
    }

    return nameError.value.isEmpty &&
        emailError.value.isEmpty &&
        passwordError.value.isEmpty &&
        confirmError.value.isEmpty;
  }

  Future<void> signup() async {
    if (isLoading.value || !validate()) return;
    isLoading.value = true;
    try {
      await api.post(
        ApiEndpoints.register,
        auth: false,
        body: {
          'name': nameController.text.trim(),
          'email': emailController.text.trim(),
          'password': passwordController.text,
        },
      );
      if (!isClosed) Get.back();
      Get.snackbar('Done', 'Account created. Please log in.');
    } on ApiException catch (e) {
      Get.snackbar('Error', e.message);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.onClose();
  }
}
