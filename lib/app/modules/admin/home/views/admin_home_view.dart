import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:harvest/app/modules/admin/widgets/profile_view.dart';
import 'package:harvest/app/modules/admin/widgets/dashboard_page.dart';
import 'package:harvest/app/modules/admin/widgets/banner_page.dart';
import 'package:harvest/app/modules/admin/widgets/category_page.dart';
import 'package:harvest/app/modules/admin/widgets/order_page.dart';
import 'package:harvest/app/modules/admin/widgets/product_page.dart';
import 'package:harvest/app/modules/admin/widgets/user_page.dart';
import '../controllers/admin_home_controller.dart';

class AdminHomeView extends GetView<AdminHomeController> {

  final List<Widget> pages = [
    DashboardPage(),
    const ProductPage(),
    const CategoryPage(),
    const BannerPage(),
    const UserPage(),
    const OrderPage(),
    const ProfilePage(),
  ];

  AdminHomeView({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Harvest Admin"),
        centerTitle: true,
      ),

      drawer: Drawer(

        child: ListView(

          children: [

            const DrawerHeader(
              child: Text(
                "Harvest Admin",
                style: TextStyle(
                  fontSize: 24,
                ),
              ),
            ),

            ListTile(
              leading: const Icon(Icons.dashboard),
              title: const Text("Dashboard"),
              onTap: (){
                controller.changeMenu(0);
                Get.back();
              },
            ),

            ListTile(
              leading: const Icon(Icons.shopping_bag),
              title: const Text("Products"),
              onTap: (){
                controller.changeMenu(1);
                Get.back();
              },
            ),

            ListTile(
              leading: const Icon(Icons.category),
              title: const Text("Category"),
              onTap: (){
                controller.changeMenu(2);
                Get.back();
              },
            ),

            ListTile(
              leading: const Icon(Icons.image),
              title: const Text("Banner"),
              onTap: (){
                controller.changeMenu(3);
                Get.back();
              },
            ),

            ListTile(
              leading: const Icon(Icons.people),
              title: const Text("Users"),
              onTap: (){
                controller.changeMenu(4);
                Get.back();
              },
            ),

            ListTile(
              leading: const Icon(Icons.shopping_cart),
              title: const Text("Orders"),
              onTap: (){
                controller.changeMenu(5);
                Get.back();
              },
            ),
            
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Profile"),
              onTap: (){
                controller.changeMenu(6);
                Get.back();
              },
            ),

          ],

        ),

      ),

      body: Obx(
          () => pages[controller.selectedIndex.value],
        ),
    );
  }

}