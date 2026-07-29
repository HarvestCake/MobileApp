import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:harvest/app/modules/admin/product/controllers/product_controller.dart';

class ProductPage
    extends GetView<ProductController> {

  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Obx(() {

      if (controller.isLoading.value) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      }

      return ListView.builder(

        padding: const EdgeInsets.all(15),

        itemCount:
            controller.products.length,

        itemBuilder: (context, index) {

          final product =
              controller.products[index];

          return Card(

            child: ListTile(

              leading: product.image.isNotEmpty
                  ? Image.network(
                      product.image,
                      width: 60,
                      fit: BoxFit.cover,
                    )
                  : const Icon(Icons.image),

              title: Text(product.name),

              subtitle: Text(
                  "Rp ${product.price}"),

              trailing: Row(

                mainAxisSize:
                    MainAxisSize.min,

                children: [

                  IconButton(

                    icon: const Icon(
                      Icons.edit,
                    ),

                    onPressed: () {

                    },

                  ),

                  IconButton(

                    icon: const Icon(
                      Icons.delete,
                      color: Colors.red,
                    ),

                    onPressed: () {

                      controller
                          .deleteProduct(
                              product.id);

                    },

                  ),

                ],

              ),

            ),

          );

        },

      );

    });

  }

}