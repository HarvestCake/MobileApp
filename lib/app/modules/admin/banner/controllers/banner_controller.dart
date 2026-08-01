import 'dart:io';

import 'package:get/get.dart';

import '../../../../data/models/admin/banner_model.dart';
import '../../../../data/services/admin/banner_service.dart';
import '../../dashboard/controllers/dashboard_controller.dart';

class BannerController extends GetxController {
  final service = BannerService();

  var isLoading = true.obs;
  RxList<BannerModel> banners = <BannerModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadBanner();
  }

  Future<void> loadBanner() async {
    isLoading.value = true;
    try {
      banners.value = await service.getBanner();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _refreshDashboard() async {
    if (!Get.isRegistered<DashboardController>()) {
      return;
    }

    try {
      await Get.find<DashboardController>().loadDashboard();
    } catch (_) {}
  }

  Future<bool> saveBanner({
    BannerModel? existing,
    required String title,
    required String subtitle,
    required String imagePath,
  }) async {
    if (banners.length >= 5 && existing == null) {
      Get.snackbar('Batas tercapai', 'Admin hanya boleh mengupload maksimal 5 banner');
      return false;
    }

    try {
      final banner = BannerModel(
        id: existing?.id ?? '',
        title: title,
        subtitle: subtitle,
        image: imagePath,
      );

      if (existing == null) {
        await service.createBanner(banner);
      } else {
        await service.updateBanner(banner);
      }

      await loadBanner();
      await _refreshDashboard();
      Get.snackbar('Berhasil', existing == null ? 'Banner berhasil ditambahkan' : 'Banner berhasil diperbarui');
      return true;
    } catch (e) {
      final msg = e is Exception ? e.toString() : 'Tidak dapat menyimpan banner';
      Get.snackbar('Gagal', msg);
      return false;
    }
  }

  Future<void> deleteBanner(String id) async {
    try {
      await service.deleteBanner(id);
      await loadBanner();
      await _refreshDashboard();
      Get.snackbar('Berhasil', 'Banner berhasil dihapus');
    } catch (_) {
      Get.snackbar('Gagal', 'Tidak dapat menghapus banner');
    }
  }

  String imageUrl(String? value) {
    if (value == null || value.isEmpty) {
      return '';
    }

    if (value.startsWith('http://') || value.startsWith('https://')) {
      return value;
    }

    if (value.startsWith('data:image')) {
      return value;
    }

    final file = File(value);
    return file.existsSync() ? file.path : value;
  }
}
