import 'package:get/get.dart';
import 'package:harvest/app/data/services/cart_services.dart';

import '../../../data/models/favorite_model.dart';
import '../../../data/services/favorite_service.dart';

class FavoriteController extends GetxController {
  final FavoriteService favoriteService = FavoriteService();
  final CartService cartService = CartService();

  final favorites = <FavoriteModel>[].obs;

  final isLoading = false.obs;

  final cartCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    try {
      isLoading.value = true;

      favorites.assignAll(
        await favoriteService.getFavorites(),
      );

      cartCount.value =
          await cartService.getCount();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> removeFavorite(
    String productId,
  ) async {
    await favoriteService.removeFavorite(
      productId,
    );

    favorites.removeWhere(
      (item) => item.product.id == productId,
    );

    Get.snackbar(
      "Success",
      "Removed from favorite",
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  bool isFavorite(String productId) {
    return favorites.any(
      (item) => item.product.id == productId,
    );
  }

  Future<void> toggleFavorite(String productId) async {
    if (isFavorite(productId)) {
      await favoriteService.removeFavorite(productId);
    } else {
      await favoriteService.addFavorite(productId);
    }

    await loadFavorites();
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
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  Future<void> refreshFavorite() async {
    await loadFavorites();
  }
}