import 'dart:convert';
import 'dart:io';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../data/models/admin/category_model.dart';
import '../../../../data/services/admin/category_service.dart';
import '../../dashboard/controllers/dashboard_controller.dart';

class CategoryController extends GetxController {
  CategoryService? _service;

  CategoryService get service => _service ??= CategoryService();

  var isLoading = true.obs;

  RxList<CategoryModel> categories = <CategoryModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadCategory();
  }

  Future<Map<String, dynamic>> buildCategoryRequest({
    required String name,
    String? existingIconUrl,
    XFile? imageFile,
  }) async {
    final payload = <String, dynamic>{'name': name};

    if (imageFile != null) {
      final bytes = await File(imageFile.path).readAsBytes();
      final mimeType = _mimeTypeForFile(imageFile.name);
      final base64Image = base64Encode(bytes);
      payload['icon'] = 'data:$mimeType;base64,$base64Image';
      return payload;
    }

    if (existingIconUrl != null && existingIconUrl.isNotEmpty) {
      payload['icon'] = existingIconUrl;
    } else {
      payload['icon'] = '';
    }

    return payload;
  }

  String _mimeTypeForFile(String fileName) {
    final normalized = fileName.toLowerCase();

    if (normalized.endsWith('.png')) return 'image/png';
    if (normalized.endsWith('.jpg') || normalized.endsWith('.jpeg')) return 'image/jpeg';
    if (normalized.endsWith('.webp')) return 'image/webp';

    return 'application/octet-stream';
  }

  Future<void> loadCategory() async {
    isLoading.value = true;
    try {
      categories.value = await service.getCategories();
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

  Future<bool> deleteCategory(String id) async {
    try {
      await service.deleteCategory(id);
      await loadCategory();
      await _refreshDashboard();
      Get.snackbar('Berhasil', 'Kategori berhasil dihapus');
      return true;
    } catch (_) {
      Get.snackbar('Gagal', 'Tidak dapat menghapus kategori');
      return false;
    }
  }

  Future<bool> createCategory(CategoryModel category, {XFile? imageFile}) async {
    if (category.name.trim().isEmpty) {
      Get.snackbar('Validasi', 'Nama kategori wajib diisi');
      return false;
    }

    try {
      final requestBody = await buildCategoryRequest(
        name: category.name.trim(),
        existingIconUrl: category.icon,
        imageFile: imageFile,
      );

      await service.createCategory(requestBody);
      await loadCategory();
      await _refreshDashboard();
      Get.snackbar('Berhasil', 'Kategori berhasil ditambahkan');
      return true;
    } catch (_) {
      Get.snackbar('Gagal', 'Tidak dapat menyimpan kategori');
      return false;
    }
  }

  Future<bool> updateCategory(CategoryModel category, {XFile? imageFile}) async {
    if (category.name.trim().isEmpty) {
      Get.snackbar('Validasi', 'Nama kategori wajib diisi');
      return false;
    }

    try {
      final requestBody = await buildCategoryRequest(
        name: category.name.trim(),
        existingIconUrl: category.icon,
        imageFile: imageFile,
      );

      await service.updateCategory(category.id, requestBody);
      await loadCategory();
      await _refreshDashboard();
      Get.snackbar('Berhasil', 'Kategori berhasil diperbarui');
      return true;
    } catch (_) {
      Get.snackbar('Gagal', 'Tidak dapat menyimpan kategori');
      return false;
    }
  }
}