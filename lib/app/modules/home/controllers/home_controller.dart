import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:harvest/app/data/services/cart_services.dart';
import 'package:harvest/app/data/services/profile_services.dart';

import '../../../data/models/banner_model.dart';
import '../../../data/models/category_model.dart';
import '../../../data/models/product_model.dart';
import '../../../data/services/banner_service.dart';
import '../../../data/services/category_service.dart';
import '../../../data/services/product_service.dart';
import '../../../data/models/user_model.dart';

class HomeController extends GetxController {

  final BannerService bannerService = BannerService();

  final CategoryService categoryService = CategoryService();

  final ProductService productService = ProductService();

  final CartService cartService = CartService();

  final ProfileService profileService = ProfileService();

  final searchController = TextEditingController();
  final searchText = ''.obs;

  final user = Rxn<UserModel>();

  final banners = <BannerModel>[].obs;

  final categories = <CategoryModel>[].obs;

  final products = <ProductModel>[].obs;

  final popularProducts = <ProductModel>[].obs;

  final newArrival = <ProductModel>[].obs;

  final selectedCategory = RxnString();

  final cartCount = 0.obs;

  final currentBanner = 0.obs;

  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();

    loadHome();
  }

  Future<void> loadHome() async {

    try {

      isLoading.value = true;

      user.value =
          await profileService.getProfile();

      cartCount.value =
          await cartService.getCount();

      banners.assignAll(
        await bannerService.getBanners(),
      );

      categories.assignAll(
        await categoryService.getCategories(),
      );

      products.assignAll(
        await productService.getProducts(),
      );

      popularProducts.assignAll(
        await productService.getPopularProducts(),
      );

      newArrival.assignAll(
        await productService.getNewArrival(),
      );

    } finally {

      isLoading.value = false;

    }

  }

  Future<void> refreshHome() async {
    await loadHome();
  }

  Future<void> search(String keyword) async {
    selectedCategory.value = null;
    searchText.value = keyword;

    if (keyword.trim().isEmpty) {
      products.assignAll(
        await productService.getProducts(),
      );
      return;
    }

    products.assignAll(
      await productService.search(keyword),
    );
  }

  Future<void> changeCategory(
      String categoryId,
      ) async {

    selectedCategory.value = categoryId;

    products.assignAll(

      await productService.byCategory(
        categoryId,
      ),

    );

  }

  Future<void> addToCart(
      String productId,
      ) async {

    await cartService.addToCart(
      productId: productId,
    );

    cartCount.value =
    await cartService.getCount();

    Get.snackbar(
      "Success",
      "Product added to cart",
      snackPosition:
      SnackPosition.BOTTOM,
    );
  }
  String get displayName {
    final user = this.user.value;

    if (user == null) {
      return "Guest";
    }

    if (user.name.trim().isNotEmpty) {
      return user.name;
    }

    if (user.email.trim().isNotEmpty) {
      return user.email.split('@')[0];
    }

    return "Guest";
  }

  @override
  void onClose() {

    searchController.dispose();

    super.onClose();

  }

}