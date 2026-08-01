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
                                  

                  const SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Obx(
                      () {
                        final isSearching = controller.searchText.value.isNotEmpty;
                        final title = isSearching ? 'Search Results' : 'Special Recommendation';
                        final subtitle = isSearching
                            ? 'Showing products matching "${controller.searchText.value}"'
                            : 'Selected items just for you';

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(title, style: AppTextStyle.title),
                            const SizedBox(height: 8),
                            Text(subtitle, style: AppTextStyle.body.copyWith(color: Colors.grey.shade600)),
                          ],
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 20),

                  Obx(
                    () {
                      if (controller.products.isEmpty) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                controller.searchText.value.isEmpty
                                    ? 'Products are being prepared. Check back later.'
                                    : 'No products found for your search.',
                                style: AppTextStyle.body.copyWith(color: Colors.grey.shade600),
                              ),
                              const SizedBox(height: 30),
                            ],
                          ),
                        );
                      }

                      return GridView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: controller.products.length,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 18,
                          crossAxisSpacing: 18,
                          childAspectRatio: 0.43,
                        ),
                        itemBuilder: (_, index) {
                          return ProductCard(
                            product: controller.products[index],
                          );
                        },
                      );
                    },
                  ),

                  const SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      "Promotion",
                      style: AppTextStyle.title,
                    ),
                  ),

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