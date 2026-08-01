import 'dart:typed_data';

import 'package:dio/dio.dart' as dio;
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:harvest/app/data/models/admin/product_model.dart';
import 'package:harvest/app/data/models/category_model.dart';
import 'package:harvest/app/data/services/admin/product_service.dart';
import 'package:harvest/app/data/services/category_service.dart';
import 'package:harvest/app/modules/admin/dashboard/controllers/dashboard_controller.dart';
import 'package:harvest/app/modules/admin/product/controllers/product_controller.dart';

class ProductFormController extends GetxController {
  late final ProductService service;
  late final CategoryService categoryService;
  late final ImagePicker imagePicker;

  final formKey = GlobalKey<FormState>();

  final name = TextEditingController();
  final description = TextEditingController();
  final price = TextEditingController();
  final stock = TextEditingController();
  final image = TextEditingController();

  final categoryId = ''.obs;
  final categories = <CategoryModel>[].obs;
  final isLoadingCategories = false.obs;

  final isPopular = false.obs;
  final isNew = false.obs;
  final imageBytes = Rxn<Uint8List>();
  final imageFileName = ''.obs;
  XFile? selectedImageFile;

  ProductModel? product;
  final isEdit = false.obs;

  @override
void onInit() {
  super.onInit();

  service = ProductService();
  categoryService = CategoryService();
  imagePicker = ImagePicker();

  if (Get.arguments != null) {
    product = Get.arguments as ProductModel?;
    if (product != null) {
      isEdit.value = true;
    }
  }

  loadCategories();
}

  Future<void> loadCategories() async {
    isLoadingCategories.value = true;

    try {
      final result = await categoryService.getCategories();

      final uniqueCategories = <CategoryModel>[];
      final seenIds = <String>{};

      for (final category in result) {
        final normalizedId = category.id.trim();
        if (normalizedId.isEmpty) {
          continue;
        }
        if (seenIds.contains(normalizedId)) {
          continue;
        }
        seenIds.add(normalizedId);
        uniqueCategories.add(category);
      }

      categories.assignAll(uniqueCategories);

      if (categories.isNotEmpty) {
        final hasValidSelection = categories.any((category) => category.id == categoryId.value);
        if (isEdit.value && product != null) {
          loadData();
        } else if (!hasValidSelection) {
          categoryId.value = categories.first.id;
        }
      } else {
        categoryId.value = '';
      }
    } catch (e) {
      categories.clear();
      categoryId.value = '';
    } finally {
      isLoadingCategories.value = false;
    }
  }

  void loadData() {
    name.text = product!.name;
    description.text = product!.description;
    price.text = product!.price.toString();
    stock.text = product!.stock.toString();
    image.text = product!.image;
    categoryId.value = product!.categoryId;
    isPopular.value = product!.isPopular;
    isNew.value = product!.isNew;
  }

  Future<void> pickImage(ImageSource source) async {
    try {
      final pickedFile = await imagePicker.pickImage(
        source: source,
        imageQuality: 85,
      );

      if (pickedFile == null) {
        return;
      }

      final bytes = await pickedFile.readAsBytes();
      imageBytes.value = bytes;
      imageFileName.value = pickedFile.name.isNotEmpty ? pickedFile.name : 'image';
      selectedImageFile = pickedFile;
      image.text = pickedFile.name.isNotEmpty ? pickedFile.name : 'image';
    } catch (_) {
      Get.snackbar('Gagal', 'Tidak dapat mengambil gambar');
    }
  }

  Future<void> removeImage() async {
    imageBytes.value = null;
    imageFileName.value = '';
    selectedImageFile = null;
    image.text = '';
  }

  Future<dio.FormData> buildFormData({
    required int priceValue,
    required int stockValue,
  }) async {
    final fields = <MapEntry<String, String>>[
      MapEntry('name', name.text.trim()),
      MapEntry('description', description.text.trim()),
      MapEntry('price', priceValue.toString()),
      MapEntry('stock', stockValue.toString()),
      MapEntry('category_id', categoryId.value),
      MapEntry('is_popular', isPopular.value.toString()),
      MapEntry('is_new', isNew.value.toString()),
    ];

    final formData = dio.FormData.fromMap({
      for (final field in fields) field.key: field.value,
    });

    if (selectedImageFile != null) {
      formData.files.add(
        MapEntry(
          'image',
          await dio.MultipartFile.fromFile(
            selectedImageFile!.path,
            filename: selectedImageFile!.name.isNotEmpty ? selectedImageFile!.name : 'image',
          ),
        ),
      );
    } else if (image.text.trim().isNotEmpty) {
      formData.fields.add(MapEntry('image', image.text.trim()));
    }

    return formData;
  }

  Future<void> _refreshLists() async {
    if (Get.isRegistered<ProductController>()) {
      await Get.find<ProductController>().loadProducts();
    }

    if (Get.isRegistered<DashboardController>()) {
      await Get.find<DashboardController>().loadDashboard();
    }
  }

  Future<void> saveProduct() async {
    if (!formKey.currentState!.validate()) return;

    final priceValue = int.tryParse(price.text.trim());
    final stockValue = int.tryParse(stock.text.trim());

    if (priceValue == null || priceValue <= 0) {
      Get.snackbar('Validasi', 'Harga harus lebih dari 0');
      return;
    }

    if (stockValue == null || stockValue < 0) {
      Get.snackbar('Validasi', 'Stok tidak boleh negatif');
      return;
    }

    if (categoryId.value.isEmpty) {
      Get.snackbar('Validasi', 'Pilih kategori terlebih dahulu');
      return;
    }

    try {
      final formData = await buildFormData(
        priceValue: priceValue,
        stockValue: stockValue,
      );

      if (isEdit.value && product != null) {
        await service.updateProduct(product!.id, formData);
      } else {
        await service.createProduct(formData);
      }

      await _refreshLists();
      Get.back();
      Get.snackbar('Berhasil', 'Produk berhasil disimpan');
    } catch (e) {
      final msg = e is Exception ? e.toString() : 'Tidak dapat menyimpan produk';
      Get.snackbar('Gagal', msg);
    }
  }
}