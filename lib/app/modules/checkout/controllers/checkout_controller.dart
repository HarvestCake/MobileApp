import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/address_model.dart';
import '../../../data/models/cart_model.dart';
import '../../../data/services/address_service.dart';
import '../../../data/services/auth_service.dart';
import '../../../data/services/cart_services.dart';
import '../../../data/services/checkout_service.dart';
import '../../../routes/app_pages.dart';

class CheckoutController extends GetxController {
  final CheckoutService checkoutService = CheckoutService();
  final CartService cartService = CartService();
  final AddressService addressService = AddressService();
  final AuthService authService = AuthService();

  final carts = <CartModel>[].obs;
  final addresses = <AddressModel>[].obs;
  final selectedAddressId = ''.obs;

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

      final user = authService.currentUser;
      if (user != null) {
        final savedAddresses = await addressService.getAddress(user.id);
        addresses.assignAll(savedAddresses);

        if (savedAddresses.isNotEmpty) {
          final defaultAddress = savedAddresses.firstWhere(
            (item) => item.isDefault,
            orElse: () => savedAddresses.first,
          );
          selectedAddressId.value = defaultAddress.id;
          addressController.text = defaultAddress.detailAddress;
        }
      }
    } finally {
      isLoading.value = false;
    }
  }

  void selectAddress(AddressModel address) {
    selectedAddressId.value = address.id;
    addressController.text = address.detailAddress;
  }

  void changePayment(String? payment) {
    if (payment == null) return;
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
        paymentMethod: selectedPayment.value,
        address: addressController.text,
      );

      await cartService.clearCart();

      Get.offAllNamed(Routes.ORDER);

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