import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:harvest/app/modules/cart/controllers/cart_controller.dart';

import '../../../theme/app_colors.dart';
import '../../../theme/app_text_style.dart';
import '../controllers/product_detail_controller.dart';

class ProductDetailView extends GetView<ProductDetailController> {
  const ProductDetailView({super.key});


  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Detail Produk'),
        centerTitle: true,
      ),
      body: Obx(
        () {
          final product = controller.product.value;
          if (product == null) {
            return const Center(
              child: Text('Produk tidak ditemukan'),
            );
          }

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: 320,
                        child: Image.network(
                          product.image.isNotEmpty
                              ? product.image
                              : 'https://via.placeholder.com/400',
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: Colors.grey.shade200,
                            child: const Center(
                              child: Icon(Icons.broken_image, size: 56),
                            ),
                          ),
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(24),
                          ),
                        ),
                        padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.name,
                              style: AppTextStyle.title.copyWith(fontSize: 24),
                            ),
                            const SizedBox(height: 8),
                            if (product.categoryName.isNotEmpty)
                              Text(
                                product.categoryName,
                                style: AppTextStyle.body.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Text(
                                  'Rp ${product.price.toStringAsFixed(0)}',
                                  style: AppTextStyle.title.copyWith(
                                    fontSize: 22,
                                    color: AppColors.primary,
                                  ),
                                ),
                                if (product.oldPrice != null)
                                  Padding(
                                    padding: const EdgeInsets.only(left: 12),
                                    child: Text(
                                      'Rp ${product.oldPrice!.toStringAsFixed(0)}',
                                      style: AppTextStyle.body.copyWith(
                                        decoration: TextDecoration.lineThrough,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Icon(Icons.star, color: Colors.amber, size: 18),
                                const SizedBox(width: 6),
                                Text(
                                  product.rating.toStringAsFixed(1),
                                  style: AppTextStyle.body,
                                ),
                                const SizedBox(width: 18),
                                Text(
                                  'Stok ${product.stock}',
                                  style: AppTextStyle.body,
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),
                            Text(
                              'Deskripsi Produk',
                              style: AppTextStyle.title.copyWith(fontSize: 18),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              product.description,
                              style: AppTextStyle.body,
                            ),
                            const SizedBox(height: 24),
                            Text(
                              'Jumlah',
                              style: AppTextStyle.title.copyWith(fontSize: 18),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                _buildQuantityButton(
                                  icon: Icons.remove,
                                  onTap: controller.decreaseQuantity,
                                ),
                                const SizedBox(width: 16),
                                Obx(
                                  () => Text(
                                    controller.quantity.value.toString(),
                                    style: AppTextStyle.title.copyWith(fontSize: 18),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                _buildQuantityButton(
                                  icon: Icons.add,
                                  onTap: controller.increaseQuantity,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                color: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Row(
                    children: [
                      const SizedBox(width: 14),
                      Expanded(
                        child: InkWell(
                          onTap: () {
                                cartController.addCart(product.id);
                              },
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.secondary,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            child: const Text('Masukkan ke Keranjang'),
                          ),
                        ),
                      ),
                      
                      const SizedBox(width: 14),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: controller.goToCheckout,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: const Text('Checkout'),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildQuantityButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Icon(icon, color: AppColors.primary),
      ),
    );
  }
}
