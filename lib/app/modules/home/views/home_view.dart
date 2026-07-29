import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:harvest/app/widgets/banner_slider.dart';
import 'package:harvest/app/widgets/category_card.dart';
import 'package:harvest/app/widgets/custom_app_bar.dart';
import 'package:harvest/app/widgets/product_card.dart';
import 'package:harvest/app/widgets/search_bar_widget.dart';

import '../controllers/home_controller.dart';

import '../../../theme/app_colors.dart';
import '../../../theme/app_text_style.dart';



class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F8F8),

      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: controller.refreshHome,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CustomAppBar(),

                  const SizedBox(height: 15),

                  const SearchBarWidget(),

                  const SizedBox(height: 20),

                  const BannerSlider(),

                  const SizedBox(height: 25),

                  /// CATEGORY
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Text(
                          "Categories",
                          style: AppTextStyle.title,
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: () {},
                          child: const Text("See All"),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),

                  CategoryCard(),

                  const SizedBox(height: 30),
                                    /// ===========================
                  /// POPULAR PRODUCT
                  /// ===========================

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Text(
                          "Popular Products",
                          style: AppTextStyle.title,
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: () {},
                          child: const Text("See All"),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  SizedBox(
                    height: 310,
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      scrollDirection: Axis.horizontal,
                      itemCount: controller.popularProducts.length,
                      itemBuilder: (_, index) {
                        return ProductCard(
                          product: controller.popularProducts[index],
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 30),

                  /// ===========================
                  /// NEW ARRIVAL
                  /// ===========================

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Text(
                          "New Arrival",
                          style: AppTextStyle.title,
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: () {},
                          child: const Text("See All"),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  SizedBox(
                    height: 310,
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      scrollDirection: Axis.horizontal,
                      itemCount: controller.newArrival.length,
                      itemBuilder: (_, index) {
                        return ProductCard(
                          product: controller.newArrival[index],
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 30),

                  /// ===========================
                  /// SPECIAL RECOMMENDATION
                  /// ===========================

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      "Special Recommendation",
                      style: AppTextStyle.title,
                    ),
                  ),

                  const SizedBox(height: 15),

                  GridView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.products.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 18,
                      crossAxisSpacing: 18,
                      childAspectRatio: .62,
                    ),
                    itemBuilder: (_, index) {
                      return ProductCard(
                        product: controller.products[index],
                      );
                    },
                  ),

                  const SizedBox(height: 30),
                                    /// ===========================
                  /// PROMOTION
                  /// ===========================

                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        const Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Freshly Baked Everyday",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Enjoy premium cakes, breads, pastries and cookies made with the finest ingredients.",
                                style: TextStyle(
                                  color: Colors.white70,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 15),

                        Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Icon(
                            Icons.bakery_dining,
                            color: Colors.white,
                            size: 40,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}