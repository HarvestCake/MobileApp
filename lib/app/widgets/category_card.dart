import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../modules/home/controllers/home_controller.dart';
import '../theme/app_colors.dart';

class CategoryCard extends GetView<HomeController> {
  CategoryCard({super.key});

  IconData _getIcon(String iconName) {
    switch (iconName.toLowerCase()) {
      case "cake":
        return Icons.cake;

      case "bread":
        return Icons.bakery_dining;

      case "pastry":
        return Icons.breakfast_dining;

      case "cookie":
        return Icons.cookie;

      case "cookies":
        return Icons.cookie;

      case "donut":
        return Icons.donut_small;

      case "coffee":
        return Icons.coffee;

      default:
        return Icons.bakery_dining;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 95,
      child: Obx(
        () {
          if (controller.categories.isEmpty) {
            return const Center(
              child: Text(
                "No Category",
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: controller.categories.length,
            itemBuilder: (_, index) {
              final category = controller.categories[index];

              final selected =
                  controller.selectedCategory.value == category.id;

              return GestureDetector(
                onTap: () {
                  controller.changeCategory(category.id);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.only(right: 15),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? AppColors.primary
                        : Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: .15),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment:
                        MainAxisAlignment.center,
                    children: [
                      Icon(
                        _getIcon(category.icon),
                        color: selected
                            ? Colors.white
                            : AppColors.primary,
                        size: 28,
                      ),

                      const SizedBox(height: 8),

                      Text(
                        category.name,
                        style: TextStyle(
                          color: selected
                              ? Colors.white
                              : Colors.black87,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}