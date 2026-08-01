import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../data/models/product_model.dart';
import '../modules/cart/controllers/cart_controller.dart';
import '../modules/favorite/controllers/favorite_controller.dart';
import '../routes/app_pages.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_style.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;

  const ProductCard({
    super.key,
    required this.product,
  });

  Widget _buildProductImage(String imageUrl) {
    if (imageUrl.isEmpty) {
      return Container(
        color: Colors.grey.shade200,
        alignment: Alignment.center,
        child: const Icon(
          Icons.image,
          size: 45,
          color: Colors.grey,
        ),
      );
    }

    if (imageUrl.startsWith('data:image')) {
      try {
        final uri = Uri.parse(imageUrl);
        final bytes = uri.data?.contentAsBytes();
        if (bytes != null) {
          return Image.memory(
            bytes,
            fit: BoxFit.cover,
          );
        }
      } catch (_) {}
    }

    final uri = Uri.tryParse(imageUrl);

    if (uri != null && (uri.scheme == 'http' || uri.scheme == 'https')) {
      return Image.network(
        imageUrl,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) {
          return Container(
            color: Colors.grey.shade200,
            alignment: Alignment.center,
            child: const Icon(
              Icons.broken_image,
              size: 45,
              color: Colors.grey,
            ),
          );
        },
      );
    }

    if (!kIsWeb) {
      final file = File(imageUrl);
      if (file.existsSync()) {
        return Image.file(
          file,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) {
            return Container(
              color: Colors.grey.shade200,
              alignment: Alignment.center,
              child: const Icon(
                Icons.broken_image,
                size: 45,
                color: Colors.grey,
              ),
            );
          },
        );
      }
    }

    return Container(
      color: Colors.grey.shade200,
      alignment: Alignment.center,
      child: const Icon(
        Icons.broken_image,
        size: 45,
        color: Colors.grey,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final favoriteController = Get.find<FavoriteController>();
    final cartController = Get.find<CartController>();

    return GestureDetector(
      onTap: () {
        Get.toNamed(
          Routes.PRODUCT_DETAIL,
          arguments: product,
        );
      },
      child: Container(
        width: 190,
        margin: const EdgeInsets.only(right: 16, bottom: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.08),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          children: [

            /// CARD
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// IMAGE
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(22),
                  ),
                  child: SizedBox(
                    height: 165,
                    width: double.infinity,
                    child: _buildProductImage(product.image),
                  ),
                ),

                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (product.categoryName.isNotEmpty)Text(
                          product.categoryName,
                          style: AppTextStyle.body.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        if (product.categoryName.isNotEmpty)const SizedBox(height: 6),

                        Text(
                          product.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const Spacer(),

                        Row(
                          children: [

                            Icon(
                              Icons.star,
                              color: Colors.amber.shade700,
                              size: 17,
                            ),

                            const SizedBox(width: 4),

                            Text(
                              product.rating.toStringAsFixed(1),
                            ),

                            const Spacer(),

                            Text(
                              "${product.stock} pcs",
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        Row(
                          children: [

                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      "Rp ${product.price.toStringAsFixed(0)}",
                                      style:
                                          AppTextStyle.title.copyWith(
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  ),

                                  if (product.oldPrice != null)
                                    FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(
                                        "Rp ${product.oldPrice!.toStringAsFixed(0)}"
                                        "id : ${product.id}",
                                        style: const TextStyle(
                                          color: Colors.grey,
                                          decoration:
                                              TextDecoration.lineThrough,
                                          fontSize: 8,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),

                            SizedBox(width: 8),

                            InkWell(
                              borderRadius:
                                  BorderRadius.circular(15),
                              onTap: () {
                                cartController.addCart(product.id);
                              },
                              child: Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  borderRadius:
                                      BorderRadius.circular(15),
                                ),
                                child: const Icon(
                                  Icons.add,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            /// FAVORITE
            Positioned(
              top: 12,
              right: 12,
              child: Obx(
                () => GestureDetector(
                  onTap: () {
                    favoriteController.toggleFavorite(product.id);
                  },
                  child: CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.white,
                    child: Icon(
                      favoriteController.isFavorite(product.id)
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: Colors.red,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}