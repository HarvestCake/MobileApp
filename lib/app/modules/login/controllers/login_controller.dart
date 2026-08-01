import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../data/services/auth_service.dart';
import '../../../routes/app_pages.dart';

class LoginController extends GetxController {
  /// Form
  final loginFormKey = GlobalKey<FormState>();

  /// Text Controller
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  /// Service
  final AuthService _authService = AuthService();

  /// Storage
  final GetStorage storage = GetStorage();

  /// Observable
  final isLoading = false.obs;
  final isPasswordHidden = true.obs;
  final rememberMe = true.obs;

  /// ==========================
  /// PASSWORD
  /// ==========================

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleRememberMe(bool? value) {
    rememberMe.value = value ?? false;
  }

  /// ==========================
  /// VALIDATOR
  /// ==========================

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Email tidak boleh kosong";
    }

    if (!GetUtils.isEmail(value.trim())) {
      return "Format email tidak valid";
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

  /// ==========================
  /// LOGIN
  /// ==========================

  Future<void> login() async {
    FocusManager.instance.primaryFocus?.unfocus();

    if (!loginFormKey.currentState!.validate()) {
      return;
    }

    try {
      isLoading.value = true;

      final loginResponse = await _authService.login(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      if (rememberMe.value) {
        storage.write("email", emailController.text.trim());
      }

      // Safely extract a message from the response without assuming a `message` getter
      print(loginResponse);
      print(loginResponse.runtimeType);
      final dynamic resp = loginResponse;
      String successMessage = "Login berhasil";

      try {
        if (resp != null) {
          // access via dynamic to avoid static type errors
          final dynamic m = resp.message ?? resp['message'] ?? resp.toString();
          if (m != null && m.toString().trim().isNotEmpty) {
            successMessage = m.toString();
          }
        }
      } catch (_) {
        // fallback to default message
      }

      Get.snackbar(
        "Berhasil",
        successMessage,
        snackPosition: SnackPosition.BOTTOM,
      );

      final user = await _authService.getMe();

      switch (user.role) {
        case "admin":
        case "master_admin":
          Get.offAllNamed(Routes.ADMIN_HOME);
          break;

        default:
          Get.offAllNamed(Routes.MAIN_NAVIGATION);
      }
    } on DioException catch (e) {
      String message = "Login gagal";

      if (e.response != null) {
        final data = e.response!.data;

        if (data is Map<String, dynamic>) {
          message = data["message"] ?? message;
        } else {
          message = data.toString();
        }
      } else {
        message = e.message ?? message;
      }

      Get.snackbar(
        "Login Gagal",
        message,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
      );
    } catch (e) {
      Get.snackbar("Error", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  /// ==========================
  /// LOGOUT
  /// ==========================

  Future<void> logout() async {
    await _authService.logout();

    storage.remove("isLogin");
    storage.remove("email");

    Get.offAllNamed(Routes.HOME);
  }

  Future<bool> forgotPassword(String email) async {
    if (email.trim().isEmpty) {
      Get.snackbar(
        "Error",
        "Email tidak boleh kosong",
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    }

    try {
      isLoading.value = true;
      await _authService.forgotPassword(email: email);

      Get.snackbar(
        "Berhasil",
        "Instruksi reset password telah dikirim ke email Anda.",
        snackPosition: SnackPosition.BOTTOM,
      );
      return true;
    } on DioException catch (e) {
      String message = "Permintaan reset password gagal";
      if (e.response != null) {
        final data = e.response!.data;
        if (data is Map<String, dynamic>) {
          message = data["message"] ?? message;
        } else {
          message = data.toString();
        }
      } else {
        message = e.message ?? message;
      }

      Get.snackbar(
        "Error",
        message,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
      );
      return false;
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// ==========================
  /// LOGIN STATUS
  /// ==========================

  bool get isLoggedIn {
    return _authService.isLoggedIn();
  }

  String? get token {
    return _authService.getToken();
  }

  String get currentUserEmail {
    return storage.read("email") ?? "";
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();

    super.onClose();
  }
}
