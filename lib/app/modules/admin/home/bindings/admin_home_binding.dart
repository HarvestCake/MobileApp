import 'package:get/get.dart';
import 'package:harvest/app/modules/admin/banner/controllers/banner_controller.dart';
import 'package:harvest/app/modules/admin/category/controllers/category_controller.dart';
import 'package:harvest/app/modules/admin/user/controller/user_controller.dart';
import 'package:harvest/app/modules/admin/order/controllers/order_controller.dart';
import 'package:harvest/app/modules/admin/profile/controllers/profile_controller.dart';

import '../../dashboard/controllers/dashboard_controller.dart';
import '../controllers/admin_home_controller.dart';
import '../../product/controllers/product_controller.dart';

class AdminHomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AdminHomeController>(() => AdminHomeController());

    Get.lazyPut<DashboardController>(() => DashboardController());

    Get.lazyPut<ProductController>(() => ProductController());
    Get.lazyPut<CategoryController>(() => CategoryController());
    Get.lazyPut<BannerController>(() => BannerController());
    Get.lazyPut<UserController>(() => UserController());
    Get.lazyPut<OrderController>(() => OrderController());
    Get.lazyPut<ProfileController>(() => ProfileController());
  }
}
