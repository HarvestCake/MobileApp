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

  ProductCard({
    super.key,
    required this.product,
  });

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
        width: 185,
        margin: const EdgeInsets.only(right: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(.12),
              blurRadius: 10,
              offset: const Offset(0, 5),
            )
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// IMAGE
            Stack(
              children: [

                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(22),
                  ),
                  child: Image.network(
                    product.image,
                    height: 165,
                    width: double.infinity,
                    fit: BoxFit.cover,

                    errorBuilder: (_, __, ___) {
                      return Container(
                        height: 165,
                        color: Colors.grey.shade200,
                        child: const Icon(
                          Icons.image,
                          size: 45,
                        ),
                      );
                    },
                  ),
                ),

                Positioned(
                  top: 12,
                  right: 12,
                  child: Obx(
                    () => GestureDetector(
                      onTap: () {
                        favoriteController.toggleFavorite(
                          product.id,
                        );
                      },
                      child: CircleAvatar(
                        radius: 18,
                        backgroundColor: Colors.white,
                        child: Icon(
                          favoriteController.isFavorite(
                                  product.id)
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

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    Text(
                      product.categoryName,
                      style: AppTextStyle.body.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      product.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.title,
                    ),

                    const Spacer(),

                    Row(
                      children: [

                        Icon(
                          Icons.star,
                          size: 17,
                          color: Colors.amber.shade700,
                        ),

                        const SizedBox(width: 4),

                        Text(
                          product.rating.toString(),
                        ),

                        const Spacer(),

                        Text(
                          "${product.stock} pcs",
                          style: const TextStyle(
                            color: Colors.grey,
                          ),
                        )
                      ],
                    ),

                    const SizedBox(height: 12),

                    Row(
                      children: [

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [

                              Text(
                                "Rp ${product.price.toStringAsFixed(0)}",
                                style:
                                    AppTextStyle.title.copyWith(
                                  color:
                                      AppColors.primary,
                                ),
                              ),

                              if (product.oldPrice != null)

                                Text(
                                  "Rp ${product.oldPrice!.toStringAsFixed(0)}",
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    decoration:
                                        TextDecoration
                                            .lineThrough,
                                  ),
                                ),
                            ],
                          ),
                        ),

                        InkWell(
                          borderRadius:
                              BorderRadius.circular(15),
                          onTap: () {
                            cartController.addCart(
                                product.id);
                          },
                          child: Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius:
                                  BorderRadius.circular(
                                      15),
                            ),
                            child: const Icon(
                              Icons.add,
                              color: Colors.white,
                            ),
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}