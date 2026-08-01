import 'package:get/get.dart';
import 'package:harvest/app/data/models/product_model.dart';
import 'package:harvest/app/data/services/auth_service.dart';
import 'package:harvest/app/data/services/cart_services.dart';
import 'package:harvest/app/routes/app_pages.dart';

class ProductDetailController extends GetxController {
  final CartService cartService = CartService();
  final AuthService authService = AuthService();

  final product = Rxn<ProductModel>();
  final quantity = 1.obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is ProductModel) {
      product.value = args;
    }
  }

  Future<void> addToCart() async {
    final selected = product.value;
    if (selected == null) {
      Get.snackbar('Error', 'Produk tidak ditemukan');
      return;
    }

    if (authService.currentUser == null) {
      Get.snackbar('Error', 'Silakan login terlebih dahulu');
      return;
    }

    isLoading.value = true;
    try {
      await cartService.addToCart(
        productId: selected.id,
        quantity: quantity.value,
      );
      Get.snackbar(
        'Berhasil',
        'Produk berhasil ditambahkan ke keranjang',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar('Error', 'Gagal menambahkan ke keranjang');
    } finally {
      isLoading.value = false;
    }
  }

  void goToCheckout() {
    Get.toNamed(Routes.CHECKOUT);
  }

  void increaseQuantity() {
    quantity.value++;
  }

  void decreaseQuantity() {
    if (quantity.value > 1) {
      quantity.value--;
    }
  }
}
