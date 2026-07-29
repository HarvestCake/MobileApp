import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../modules/home/controllers/home_controller.dart';
import '../theme/app_colors.dart';

class SearchBarWidget extends GetView<HomeController> {
  const SearchBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    Timer? debounce;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextField(
        controller: controller.searchController,

        onChanged: (value) {
          controller.searchText.value = value;
          if (debounce?.isActive ?? false) {
            debounce!.cancel();
          }

          debounce = Timer(
            const Duration(milliseconds: 500),
            () {
              controller.search(value);
            },
          );
        },

        decoration: InputDecoration(
          hintText: "Search bakery...",

          prefixIcon: const Icon(
            Icons.search,
            color: AppColors.primary,
          ),

          suffixIcon: Obx(
            () => controller.searchText.value.isEmpty
                ? const SizedBox()
                : IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      controller.searchController.clear();
                      controller.searchText.value = "";
                      controller.search("");
                    },
                  ),
          ),

          filled: true,
          fillColor: Colors.white,

          contentPadding: const EdgeInsets.symmetric(
            vertical: 16,
          ),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(
              color: AppColors.primary,
            ),
          ),
        ),
      ),
    );
  }
}