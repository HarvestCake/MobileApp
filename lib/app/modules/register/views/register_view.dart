import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:harvest/app/routes/app_pages.dart';

import '../../../theme/app_colors.dart';
import '../../../theme/app_text_style.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/primary_button.dart';
import '../controllers/register_controller.dart';

class RegisterView extends GetView<RegisterController> {
  const RegisterView({super.key});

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
              key: controller.registerFormKey,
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
                      "Create Account",
                      style: AppTextStyle.title.copyWith(
                        color: AppColors.primary,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      "Create your account to continue shopping.",
                      textAlign: TextAlign.center,
                      style: AppTextStyle.body.copyWith(
                        color: Colors.grey.shade600,
                      ),
                    ),

                    const SizedBox(height: 35),

                    /// Full Name
                    CustomTextField(
                      controller: controller.nameController,
                      label: "Full Name",
                      hint: "Enter your full name",
                      prefixIcon: Icons.person_outline,
                      validator: controller.validateName,
                    ),

                    const SizedBox(height: 20),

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
                                        /// Phone Number
                    CustomTextField(
                      controller: controller.phoneController,
                      label: "Phone Number",
                      hint: "08xxxxxxxxxx",
                      prefixIcon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                      validator: controller.validatePhone,
                    ),

                    const SizedBox(height: 20),

                    /// Password
                    Obx(
                      () => CustomTextField(
                        controller: controller.passwordController,
                        label: "Password",
                        hint: "Enter your password",
                        prefixIcon: Icons.lock_outline,
                        obscureText: controller.hidePassword.value,
                        validator: controller.validatePassword,
                        suffixIcon: IconButton(
                          onPressed: controller.togglePassword,
                          icon: Icon(
                            controller.hidePassword.value
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// Confirm Password
                    Obx(
                      () => CustomTextField(
                        controller: controller.confirmPasswordController,
                        label: "Confirm Password",
                        hint: "Re-enter your password",
                        prefixIcon: Icons.lock_outline,
                        obscureText:
                            controller.hideConfirmPassword.value,
                        validator:
                            controller.validateConfirmPassword,
                        suffixIcon: IconButton(
                          onPressed:
                              controller.toggleConfirmPassword,
                          icon: Icon(
                            controller.hideConfirmPassword.value
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    /// Register Button
                    Obx(
                      () => PrimaryButton(
                        text: "REGISTER",
                        isLoading: controller.isLoading.value,
                        onPressed: controller.register,
                      ),
                    ),

                    const SizedBox(height: 30),

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        Text(
                          "Already have an account?",
                          style: AppTextStyle.body,
                        ),
                        TextButton(
                          onPressed: () {
                            Get.offNamed(Routes.LOGIN);
                          },
                          child: Text(
                            "Login",
                            style:
                                AppTextStyle.body.copyWith(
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