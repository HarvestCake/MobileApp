import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/product_card.dart';
import '../controllers/favorite_controller.dart';

class FavoriteView extends GetView<FavoriteController> {
  const FavoriteView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorite"),
        centerTitle: true,
      ),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if(controller.favorites.isEmpty){
            return const Center(
              child: Text(
                "No Favorite Product",
              ),
            );
        }

        return GridView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: controller.favorites.length,
          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: .48,
            mainAxisSpacing: 18,
            crossAxisSpacing: 18,
          ),
          itemBuilder: (_, index) {
                final item = controller.favorites[index];
                return ProductCard(
                  product: item.product,
                );
              }
            );
          },
        ),
    );
  }
}