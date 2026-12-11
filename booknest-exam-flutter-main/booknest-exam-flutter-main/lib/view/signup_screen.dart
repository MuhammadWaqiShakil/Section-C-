import 'package:booknest_exam/constant/app_colors.dart';
import 'package:booknest_exam/controller/signup_controller.dart';
import 'package:booknest_exam/view/widgets/app_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  final SignupController controller = Get.put(SignupController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Create account',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
              ),
              const Text(
                'Join BookNest and save the books you love.',
                style: TextStyle(fontSize: 13, color: AppColors.textMuted),
              ),
              const SizedBox(height: 20),
              Obx(
                () => AppTextField(
                  label: 'Full name',
                  hint: 'Enter your full name',
                  icon: Icons.person_outline,
                  controller: controller.nameController,
                  error: controller.nameError.value,
                  keyboardType: TextInputType.name,
                ),
              ),
              const SizedBox(height: 14),
              Obx(
                () => AppTextField(
                  label: 'Email',
                  hint: 'Enter your email',
                  icon: Icons.mail_outline,
                  controller: controller.emailController,
                  error: controller.emailError.value,
                  keyboardType: TextInputType.emailAddress,
                ),
              ),
              const SizedBox(height: 14),
              Obx(
                () => AppTextField(
                  label: 'Password',
                  hint: 'At least 6 characters',
                  icon: Icons.lock_outline,
                  controller: controller.passwordController,
                  error: controller.passwordError.value,
                  obscure: controller.obscurePassword.value,
                  onToggleObscure: controller.changeObscure,
                ),
              ),
              const SizedBox(height: 14),
              Obx(
                () => AppTextField(
                  label: 'Confirm password',
                  hint: 'Re-enter your password',
                  icon: Icons.lock_outline,
                  controller: controller.confirmController,
                  error: controller.confirmError.value,
                  obscure: controller.obscureConfirm.value,
                  onToggleObscure: controller.changeObscureConfirm,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => controller.signup(),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: Obx(
                  () => FilledButton(
                    onPressed: controller.isLoading.value
                        ? null
                        : controller.signup,
                    child: controller.isLoading.value
                        ? const CircularProgressIndicator()
                        : const Text('Sign Up'),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Text(
                      'Already have an account?',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textMuted,
                      ),
                    ),
                    TextButton(
                      onPressed: () => Get.back(),
                      child: const Text('Login'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
