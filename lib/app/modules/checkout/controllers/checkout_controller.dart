import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/cart_model.dart';
import '../../../data/services/cart_services.dart';
import '../../../data/services/checkout_service.dart';

class CheckoutController extends GetxController {
  final CheckoutService checkoutService = CheckoutService();
  final CartService cartService = CartService();

  final carts = <CartModel>[].obs;

  final isLoading = false.obs;

  final total = 0.0.obs;

  final selectedPayment = "Cash".obs;

  final addressController = TextEditingController();

  final noteController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    loadCheckout();
  }

  Future<void> loadCheckout() async {
    try {
      isLoading.value = true;

      carts.assignAll(
        await cartService.getCart(),
      );

      total.value =
          await cartService.getTotal();
    } finally {
      isLoading.value = false;
    }
  }

  void changePayment(String payment) {
    selectedPayment.value = payment;
  }

  Future<void> checkout() async {
    if (addressController.text.isEmpty) {
      Get.snackbar(
        "Alamat",
        "Alamat tidak boleh kosong",
      );
      return;
    }

    try {
      isLoading.value = true;

      await checkoutService.checkout(
        paymentMethod:
            selectedPayment.value,
        address:
            addressController.text,
      );

      await cartService.clearCart();

      Get.offAllNamed("/order");

      Get.snackbar(
        "Berhasil",
        "Pesanan berhasil dibuat",
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    addressController.dispose();
    noteController.dispose();
    super.onClose();
  }
}