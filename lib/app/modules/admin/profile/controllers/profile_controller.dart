import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:harvest/app/data/models/user_model.dart';
import 'package:harvest/app/data/services/auth_service.dart';
import 'package:harvest/app/routes/app_pages.dart';

class ProfileController extends GetxController {
  final AuthService authService = AuthService();

  final isLoading = true.obs;

  final user = Rxn<UserModel>();

  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  /// ==========================
  /// GET PROFILE
  /// ==========================

  Future<void> loadProfile() async {
    try {
      isLoading.value = true;

      final result = await authService.getMe();

      user.value = result;
    } catch (e) {
      Get.snackbar(
        "Error",
        "Gagal mengambil data profile",
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// ==========================
  /// REFRESH
  /// ==========================

  Future<void> refreshProfile() async {
    await loadProfile();
  }

  /// ==========================
  /// LOGOUT
  /// ==========================

  Future<void> logout() async {
    final confirm = await Get.dialog<bool>(
      AlertDialog(
        title: const Text("Logout"),
        content: const Text(
          "Apakah Anda yakin ingin keluar dari akun?",
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () => Get.back(result: true),
            child: const Text("Logout"),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    try {
      await authService.logout();

      Get.offAllNamed(Routes.LOGIN);

      Get.snackbar(
        "Berhasil",
        "Logout berhasil",
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        "Logout gagal",
      );
    }
  }
}