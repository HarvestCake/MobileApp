import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../theme/app_colors.dart';
import '../../../routes/app_pages.dart';
import '../../../theme/app_text_style.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/primary_button.dart';
import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 20,
            ),
            child: Form(
              key: controller.loginFormKey,
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: 450,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [

                    /// Logo
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.bakery_dining,
                        color: Colors.white,
                        size: 55,
                      ),
                    ),

                    const SizedBox(height: 30),

                    Text(
                      "Welcome Back",
                      style: AppTextStyle.title.copyWith(
                        color: AppColors.primary,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      "Login to continue your bakery shopping.",
                      textAlign: TextAlign.center,
                      style: AppTextStyle.body.copyWith(
                        color: Colors.grey.shade600,
                      ),
                    ),

                    const SizedBox(height: 40),

                    /// Email
                    CustomTextField(
                      controller: controller.emailController,
                      label: "Email",
                      hint: "example@gmail.com",
                      prefixIcon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      validator: controller.validateEmail,
                    ),

                    const SizedBox(height: 20),

                    /// Password
                    Obx(
                      () => CustomTextField(
                        controller: controller.passwordController,
                        label: "Password",
                        hint: "Enter your password",
                        prefixIcon: Icons.lock_outline,
                        obscureText:
                            controller.isPasswordHidden.value,
                        validator:
                            controller.validatePassword,
                        suffixIcon: IconButton(
                          onPressed: controller
                              .togglePasswordVisibility,
                          icon: Icon(
                            controller.isPasswordHidden.value
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),
                                        /// Remember Me & Forgot Password
                    Row(
                      children: [
                        Obx(
                          () => Checkbox(
                            value: controller.rememberMe.value,
                            activeColor: AppColors.primary,
                            onChanged: controller.toggleRememberMe,
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => controller.toggleRememberMe(
                              !controller.rememberMe.value,
                            ),
                            child: Text(
                              "Remember Me",
                              style: AppTextStyle.body,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Get.snackbar(
                              "Coming Soon",
                              "Forgot Password belum tersedia.",
                              snackPosition: SnackPosition.BOTTOM,
                            );
                          },
                          child: Text(
                            "Forgot Password?",
                            style: AppTextStyle.body.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    /// Login Button
                    Obx(
                      () => SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: PrimaryButton(
                          text: "LOGIN",
                          isLoading: controller.isLoading.value,
                          onPressed: controller.login,
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    /// Divider
                    Row(
                      children: [
                        const Expanded(child: Divider()),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            "OR",
                            style: AppTextStyle.body.copyWith(
                              color: Colors.grey,
                            ),
                          ),
                        ),
                        const Expanded(child: Divider()),
                      ],
                    ),

                    const SizedBox(height: 30),

                    /// Continue as Guest
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: OutlinedButton(
                        onPressed: () {
                          Get.offAllNamed(Routes.MAIN_NAVIGATION);
                        },
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(
                            color: AppColors.primary,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: Text(
                          "Continue as Guest",
                          style: AppTextStyle.body.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    /// Register
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account?",
                          style: AppTextStyle.body,
                        ),
                        TextButton(
                          onPressed: () {
                            Get.toNamed(Routes.REGISTER);
                          },
                          child: Text(
                            "Register",
                            style: AppTextStyle.body.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                                      ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}