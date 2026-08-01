import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:harvest/app/data/models/product_model.dart';
import 'package:harvest/app/modules/main_navigation/controllers/main_navigation_controller.dart';
import 'package:harvest/app/routes/app_pages.dart';

import '../../../theme/app_colors.dart';
import '../../../theme/app_text_style.dart';
import '../controllers/cart_controller.dart';

class CartView extends GetView<CartController> {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F8F8),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          "My Cart",
          style: AppTextStyle.title,
        ),
      ),

      body: Obx(() {
        if (controller.carts.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.shopping_cart_outlined,
                  size: 90,
                  color: Colors.grey.shade400,
                ),

                const SizedBox(height: 20),

                Text(
                  "Your Cart is Empty",
                  style: AppTextStyle.title,
                ),

                const SizedBox(height: 10),

                Text(
                  "Looks like you haven't added any bakery products yet.",
                  textAlign: TextAlign.center,
                  style: AppTextStyle.body.copyWith(
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: () {
                    print("Shop Now button pressed");
                    Get.offAllNamed(
                      Routes.MAIN_NAVIGATION,
                      arguments: 0,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    minimumSize: const Size(180, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    "Shop Now",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        return Column(
          children: [

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: controller.carts.length,
                itemBuilder: (context, index) {
                  final item = controller.carts[index];
                  return FutureBuilder<ProductModel>(
                    future: controller.getProductById(item.product_id),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 18),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(.12),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const SizedBox(
                            height: 120,
                            child: Center(child: CircularProgressIndicator()),
                          ),
                        );
                      }

                      if (snapshot.hasError || !snapshot.hasData) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 18),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(.12),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const SizedBox(
                            height: 120,
                            child: Center(child: Text('Product tidak tersedia')),
                          ),
                        );
                      }

                      final product = snapshot.data!;
                      return Container(
                        margin: const EdgeInsets.only(bottom: 18),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(.12),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                product.image,
                                width: 90,
                                height: 90,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) {
                                  return Container(
                                    width: 90,
                                    height: 90,
                                    color: Colors.grey.shade200,
                                    child: const Icon(Icons.image),
                                  );
                                },
                              ),
                            ),

                            const SizedBox(width: 14),

                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product.name,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTextStyle.title.copyWith(
                                      fontSize: 16,
                                    ),
                                  ),

                                  const SizedBox(height: 4),

                                  Text(
                                    product.categoryName,
                                    style: AppTextStyle.body.copyWith(
                                      color: Colors.grey,
                                      fontSize: 13,
                                    ),
                                  ),

                                  const SizedBox(height: 10),

                                  Text(
                                    "Rp ${product.price.toStringAsFixed(0)}",
                                    style: AppTextStyle.title.copyWith(
                                      color: AppColors.primary,
                                    ),
                                  ),

                                  const SizedBox(height: 12),

                                  Row(
                                    children: [
                                      InkWell(
                                        onTap: () =>
                                            controller.decreaseQty(item),
                                        borderRadius:
                                            BorderRadius.circular(8),
                                        child: Container(
                                          width: 32,
                                          height: 32,
                                          decoration: BoxDecoration(
                                            color: Colors.grey.shade200,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: const Icon(
                                            Icons.remove,
                                            size: 18,
                                          ),
                                        ),
                                      ),

                                      Padding(
                                        padding:
                                            const EdgeInsets.symmetric(
                                          horizontal: 14,
                                        ),
                                        child: Text(
                                          "${item.quantity}",
                                          style: const TextStyle(
                                            fontWeight:
                                                FontWeight.bold,
                                            fontSize: 16,
                                          ),
                                        ),
                                      ),

                                      InkWell(
                                        onTap: () =>
                                            controller.increaseQty(item),
                                        borderRadius:
                                            BorderRadius.circular(8),
                                        child: Container(
                                          width: 32,
                                          height: 32,
                                          decoration: BoxDecoration(
                                            color: AppColors.primary,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: const Icon(
                                            Icons.add,
                                            color: Colors.white,
                                            size: 18,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            IconButton(
                              onPressed: () {
                                controller.removeItem(item.id);
                              },
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Colors.red,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ), 

            Container(
              padding: const EdgeInsets.fromLTRB(
                20,
                20,
                20,
                25,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(25),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x14000000),
                    blurRadius: 15,
                    offset: Offset(0, -4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Obx(
                    () => _buildSummaryRow(
                      "Subtotal",
                      "Rp ${controller.subtotal.toStringAsFixed(0)}",
                    ),
                  ),
                  const SizedBox(height: 10),
                    Obx(
                      () => _buildSummaryRow(
                        "Delivery",
                        "Rp ${controller.delivery.value.toStringAsFixed(0)}",
                      ),
                    ),
                  const SizedBox(height: 10),
                  Obx(
                      () => _buildSummaryRow(
                        "Discount",
                        "- Rp ${controller.discount.value.toStringAsFixed(0)}",
                      ),
                    ),

                  const Divider(height: 30),
                    Obx(
                      () => _buildSummaryRow(
                        "Total",
                        "Rp ${controller.total.value.toStringAsFixed(0)}",
                        isTotal: true,
                      ),
                    ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            AppColors.primary,
                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(
                                  14),
                        ),
                      ),
                      onPressed: () {
                        Get.offNamed(
                          Routes.CHECKOUT,
                          arguments: {
                            'subtotal': controller.subtotal,
                            'delivery': controller.delivery.value,
                            'discount': controller.discount.value,
                            'total': controller.total.value,
                          },);
                      },
                      child: const Text(
                        "Proceed to Checkout",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildSummaryRow(
    String title,
    String value, {
    bool isTotal = false,
  }) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: isTotal ? 17 : 15,
            fontWeight: isTotal
                ? FontWeight.bold
                : FontWeight.w500,
            color: isTotal
                ? Colors.black
                : Colors.grey[700],
          ),
        ),

        const Spacer(),

        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 18 : 15,
            fontWeight: FontWeight.bold,
            color: isTotal
                ? AppColors.primary
                : Colors.black87,
          ),
        ),
      ],
    );
  }
}