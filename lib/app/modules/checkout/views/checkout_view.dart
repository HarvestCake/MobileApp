import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:harvest/app/modules/main_navigation/controllers/main_navigation_controller.dart';
import 'package:harvest/app/routes/app_pages.dart';

import '../../../theme/app_colors.dart';
import '../../../theme/app_text_style.dart';
import '../controllers/checkout_controller.dart';

class CheckoutView extends GetView<CheckoutController> {
  const CheckoutView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
           Get.offAllNamed(
  Routes.MAIN_NAVIGATION,
  arguments: 2,
);
          }
        ),
        title: const Text('Pesanan Saya'),
        centerTitle: true,
      ),
      body: Obx(
        () {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Pilih Alamat', style: AppTextStyle.title),
                const SizedBox(height: 12),
                if (controller.addresses.isEmpty) ...[
                  const Text('Belum ada alamat. Tambahkan alamat di profil.'),
                ] else ...[
                  ...controller.addresses.map(
                    (address) {
                      return GestureDetector(
                        onTap: () => controller.selectAddress(address),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: controller.selectedAddressId.value == address.id
                                  ? AppColors.primary
                                  : Colors.grey.shade300,
                              width: 1.5,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(address.recipientName, style: AppTextStyle.title.copyWith(fontSize: 16)),
                              const SizedBox(height: 6),
                              Text(address.detailAddress),
                              Text('${address.city}, ${address.province}'),
                              Text('Kec. ${address.district} • ${address.postalCode}'),
                              if (address.isDefault)
                                Padding(
                                  padding: const EdgeInsets.only(top: 6),
                                  child: Text('Alamat utama', style: AppTextStyle.body.copyWith(color: AppColors.primary)),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ).toList(),
                ],
                const SizedBox(height: 20),
                Text('Metode Pembayaran', style: AppTextStyle.title),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: RadioListTile<String>(
                        value: 'Cash',
                        groupValue: controller.selectedPayment.value,
                        title: const Text('Cash'),
                        onChanged: controller.changePayment,
                      ),
                    ),
                    Expanded(
                      child: RadioListTile<String>(
                        value: 'Transfer',
                        groupValue: controller.selectedPayment.value,
                        title: const Text('Transfer'),
                        onChanged: controller.changePayment,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text('Alamat Pengiriman', style: AppTextStyle.title),
                const SizedBox(height: 12),
                TextField(
                  controller: controller.addressController,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Alamat pengiriman',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 20),
                Text('Order Summary', style: AppTextStyle.title),
                const SizedBox(height: 12),
                _buildSummaryRow('Subtotal', 'Rp ${controller.total.value.toStringAsFixed(0)}'),
                const SizedBox(height: 8),
                _buildSummaryRow('Delivery', 'Rp 15000'),
                const SizedBox(height: 8),
                _buildSummaryRow('Discount', '- Rp 0'),
                const Divider(height: 30),
                _buildSummaryRow('Total', 'Rp ${(controller.total.value + 15000).toStringAsFixed(0)}', isTotal: true),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: controller.checkout,
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                    child: const Text('Bayar Sekarang'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSummaryRow(String title, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTextStyle.body),
        Text(value, style: AppTextStyle.body.copyWith(fontWeight: isTotal ? FontWeight.bold : FontWeight.normal)),
      ],
    );
  }
}
