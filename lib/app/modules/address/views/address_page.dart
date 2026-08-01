import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/address_controller.dart';
import 'address_form_view.dart';

class AddressView extends GetView<AddressController> {

  const AddressView({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Shipping Address"),
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Get.to(() => const AddressFormView());
        },
      ),

      body: Obx(() {

        if(controller.loading.value){

          return const Center(
            child: CircularProgressIndicator(),
          );

        }

        if(controller.addresses.isEmpty){

          return const Center(
            child: Text("Belum ada alamat"),
          );

        }

        return ListView.builder(

          itemCount: controller.addresses.length,

          itemBuilder: (_,i){

            final item = controller.addresses[i];

            return Card(

              margin: const EdgeInsets.all(12),

              child: ListTile(

                title: Text(item.recipientName),

                subtitle: Text(
                  "${item.detailAddress}\n${item.city}, ${item.province}",
                ),

                trailing: PopupMenuButton(

                  itemBuilder: (_)=>[

                    const PopupMenuItem(
                      value: 0,
                      child: Text("Edit"),
                    ),

                    const PopupMenuItem(
                      value: 1,
                      child: Text("Hapus"),
                    ),

                  ],

                  onSelected: (value){

                    if(value==0){
                      Get.to(() => AddressFormView(address: item));
                      return;
                    }

                    if(value==1){
                      controller.delete(item.id);
                    }

                  },

                ),

              ),

            );

          },

        );

      }),

    );

  }

}