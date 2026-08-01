import 'package:get/get.dart';
import 'package:harvest/app/data/models/product_model.dart';
import 'package:harvest/app/data/services/cart_services.dart';
import 'package:harvest/app/data/services/product_service.dart';
import '../../../data/models/cart_model.dart';

class CartController extends GetxController {
  final CartService cartService = CartService();
  final ProductService productService = ProductService();

  final carts = <CartModel>[].obs;

  final isLoading = false.obs;

  final total = 0.0.obs;
  final delivery = 15000.0.obs;
  final discount = 0.0.obs;
  double get subtotal {
    return total.value - delivery.value + discount.value;
  }

  final itemCount = 0.obs;

  @override
  void onInit() {
    super.onInit();

    loadCart();
  }

  Future<void> loadCart() async {
    try {
      isLoading.value = true;

      carts.assignAll(await cartService.getCart());

      total.value = await cartService.getTotal();

      itemCount.value = await cartService.getCount();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshCart() async {
    await loadCart();
  }

  Future<void> addCart(String productId) async {
    
    await cartService.addToCart(
      productId: productId,
    );

    await loadCart();

    Get.snackbar(
      "Success",
      "Product added to cart",
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  Future<void> increaseQty(CartModel item) async {
    await cartService.updateQuantity(
      cartId: item.id,
      quantity: item.quantity + 1,
    );

    await loadCart();
  }

  Future<void> decreaseQty(CartModel item) async {
    if (item.quantity <= 1) {
      await removeItem(item.id);
      return;
    }

    await cartService.updateQuantity(
      cartId: item.id,
      quantity: item.quantity - 1,
    );

    await loadCart();
  }

  Future<void> removeItem(String cartId) async {
    await cartService.removeItem(cartId);

    await loadCart();

    Get.snackbar(
      "Success",
      "Product removed",
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  Future<void> clearCart() async {
    await cartService.clearCart();

    carts.clear();

    total.value = 0;

    itemCount.value = 0;
  }

  Future<ProductModel> getProductById(String productId) async {
    try {
      isLoading.value = true;

      final product = await productService.getProduct(productId);
      return product;
    } finally {
      isLoading.value = false;
    }
  }
}
