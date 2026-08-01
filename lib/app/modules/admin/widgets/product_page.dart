import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:harvest/app/modules/admin/product/controllers/product_controller.dart';
import 'package:harvest/app/theme/app_colors.dart';
import 'package:harvest/app/theme/app_text_style.dart';

class ProductPage extends GetView<ProductController> {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.products.isEmpty) {
          return Center(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.inventory_2_outlined, size: 64, color: AppColors.primary),
                  const SizedBox(height: 12),
                  Text('Tidak ada produk', style: AppTextStyle.heading),
                  const SizedBox(height: 8),
                  Text('Tambahkan produk pertama Anda untuk mulai tampilkan katalog.', style: AppTextStyle.body.copyWith(color: AppColors.grey)),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () => controller.loadProducts(),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Muat ulang'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(15),
          itemCount: controller.products.length,
          itemBuilder: (context, index) {
            final product = controller.products[index];

            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: _buildImage(product.image),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(product.name, style: AppTextStyle.heading),
                        const SizedBox(height: 4),
                        Text('Rp ${product.price}', style: AppTextStyle.body.copyWith(color: AppColors.primary)),
                        const SizedBox(height: 4),
                        Text('${product.stock} stok', style: AppTextStyle.small.copyWith(color: AppColors.grey)),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit_outlined),
                        color: AppColors.primary,
                        onPressed: () => controller.editProduct(product),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline),
                        color: Colors.redAccent,
                        onPressed: () => controller.deleteProduct(product.id),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => controller.addProduct(),
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildImage(String imageValue) {
    if (imageValue.isEmpty) {
      return Center(child: Icon(Icons.image_outlined, color: AppColors.secondary));
    }

    if (imageValue.startsWith('data:image')) {
      try {
        final encoded = imageValue.split(',').last;
        final bytes = base64Decode(encoded);
        return Image.memory(bytes, fit: BoxFit.cover);
      } catch (_) {
        return Center(child: Icon(Icons.broken_image_outlined, color: AppColors.secondary));
      }
    }

    return Image.network(
      imageValue,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Center(child: Icon(Icons.broken_image_outlined, color: AppColors.secondary)),
    );
  }
}