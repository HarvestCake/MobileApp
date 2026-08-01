import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/user_model.dart';
import '../../../data/services/profile_services.dart';
import '../../../routes/app_pages.dart';
import 'package:get_storage/get_storage.dart';

class ProfileController extends GetxController {
  final ProfileService profileService =
      ProfileService();

  final isLoading = false.obs;

  final user = Rxn<UserModel>();
  final userName = ''.obs;
  final email = ''.obs;

  final nameController =
      TextEditingController();

  final emailController =
      TextEditingController();

  final image = ''.obs;

  @override
  void onInit() {
    super.onInit();

    loadProfile();
  }

  Future<void> loadProfile() async {
    try {
      isLoading.value = true;

      user.value =
          await profileService.getProfile();

      nameController.text =
          user.value?.name ?? "";
      userName.value = user.value?.name ?? "";

      emailController.text =
          user.value?.email ?? "";
      email.value = user.value?.email ?? "";

      image.value =
          user.value?.image ?? "";
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> updateProfile() async {
    try {
      isLoading.value = true;

      await profileService.updateProfile(
        name: nameController.text,
        email: emailController.text,
        image: image.value,
      );

      await loadProfile();

      Get.snackbar(
        "Success",
        "Profile berhasil diperbarui",
      );
      return true;
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> changePassword(
      String oldPassword,
      String newPassword) async {
    try {
      await profileService.changePassword(
        oldPassword: oldPassword,
        newPassword: newPassword,
      );

      Get.snackbar(
        "Success",
        "Password berhasil diubah",
      );
      return true;
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
      );
      return false;
    }
  }

  void logout() {
    Get.defaultDialog(
      title: "Logout",
      middleText: "Anda yakin mau logout?",
      textCancel: "Tidak",
      textConfirm: "Ya",
      confirmTextColor: Colors.white,
      onConfirm: () async {
        final storage = GetStorage();
        await storage.erase();
        Get.offAllNamed(Routes.LOGIN);
      },
    );
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    super.onClose();
  }
}