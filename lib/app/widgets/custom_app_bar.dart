import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:harvest/app/modules/main_navigation/controllers/main_navigation_controller.dart';

import '../modules/home/controllers/home_controller.dart';
import '../routes/app_pages.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_style.dart';

class CustomAppBar extends GetView<HomeController> {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 15, 20, 10),
        child: Obx(() {
          final image = controller.user.value?.image;

          return Row(
            children: [
              /// Profile
              CircleAvatar(
                radius: 25,
                backgroundColor: AppColors.primary.withOpacity(.15),

                backgroundImage: image != null && image.isNotEmpty
                    ? NetworkImage(image)
                    : null,

                child: image == null || image.isEmpty
                    ? const Icon(Icons.person, color: AppColors.primary)
                    : null,
              ),

              const SizedBox(width: 15),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Welcome Back 👋",
                      style: AppTextStyle.body.copyWith(color: Colors.grey),
                    ),

                    const SizedBox(height: 3),

                    Text(controller.displayName, style: AppTextStyle.title),
                  ],
                ),
              ),

              Stack(
                clipBehavior: Clip.none,
                children: [
                  IconButton(
                    onPressed: () {
                      Get.offAllNamed(
                        Routes.MAIN_NAVIGATION,
                        arguments: 2,
                      );
                    },
                    icon: const Icon(Icons.shopping_cart_outlined),
                  ),
                  if (controller.cartCount.value > 0)
                    Positioned(
                      top: -3,
                      right: -3,
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          controller.cartCount.value.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          );
        }),
      ),
    );
  }
}
