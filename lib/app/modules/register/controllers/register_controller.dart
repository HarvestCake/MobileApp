import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/services/auth_service.dart';
import '../../../routes/app_pages.dart';

class RegisterController extends GetxController {
  final registerFormKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isLoading = false.obs;
  final hidePassword = true.obs;
  final hideConfirmPassword = true.obs;

  final AuthService authService = AuthService();

  void togglePassword() {
    hidePassword.value = !hidePassword.value;
  }

  void toggleConfirmPassword() {
    hideConfirmPassword.value = !hideConfirmPassword.value;
  }

  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Nama tidak boleh kosong";
    }

    if (value.trim().length < 3) {
      return "Nama minimal 3 karakter";
    }

    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Email tidak boleh kosong";
    }

    if (!GetUtils.isEmail(value.trim())) {
      return "Format email tidak valid";
    }

    return null;
  }

  String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Nomor HP tidak boleh kosong";
    }

    if (!GetUtils.isPhoneNumber(value.trim())) {
      return "Nomor HP tidak valid";
    }

    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password tidak boleh kosong";
    }

    if (value.length < 6) {
      return "Password minimal 6 karakter";
    }

    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Konfirmasi password tidak boleh kosong";
    }

    if (value != passwordController.text) {
      return "Password tidak sama";
    }

    return null;
  }

  Future<void> register() async {
    if (!registerFormKey.currentState!.validate()) {
      return;
    }

    if (passwordController.text !=
        confirmPasswordController.text) {
      Get.snackbar(
        "Error",
        "Konfirmasi password tidak sama",
      );
      return;
    }

    try {
      isLoading.value = true;

      await authService.register(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text,
        phone: phoneController.text.trim(),
      );

      Get.snackbar(
        "Berhasil",
        "Akun berhasil dibuat, silahkan login",
      );

      Get.offNamed(Routes.LOGIN);
    } on DioException catch (e) {
      Get.snackbar(
        "Error",
        e.response?.data["detail"] ??
            "Terjadi kesalahan",
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    super.onClose();
  }
}