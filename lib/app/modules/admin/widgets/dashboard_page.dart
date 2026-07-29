import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:harvest/app/modules/admin/dashboard/controllers/dashboard_controller.dart';
import 'package:harvest/app/modules/admin/widgets/dashboard_card.dart';

class DashboardPage extends GetView<DashboardController> {

  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Obx(() {

      if(controller.isLoading.value){

        return const Center(
          child: CircularProgressIndicator(),
        );

      }

      final data = controller.dashboard.value;

      if(data == null){

        return const Center(
          child: Text("Tidak ada data"),
        );

      }

      return GridView.count(

        padding: const EdgeInsets.all(20),

        crossAxisCount: 2,

        crossAxisSpacing: 16,

        mainAxisSpacing: 16,

        children: [

          DashboardCard(
            title: "User",
            value: data.totalUser.toString(),
            icon: Icons.people,
          ),

          DashboardCard(
            title: "Produk",
            value: data.totalProduct.toString(),
            icon: Icons.shopping_bag,
          ),

          DashboardCard(
            title: "Kategori",
            value: data.totalCategory.toString(),
            icon: Icons.category,
          ),

          DashboardCard(
            title: "Order",
            value: data.totalOrder.toString(),
            icon: Icons.shopping_cart,
          ),

        ],
      );
    });
  }
}