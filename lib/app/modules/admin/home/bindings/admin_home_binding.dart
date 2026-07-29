import 'package:get/get.dart';

import '../../dashboard/controllers/dashboard_controller.dart';
import '../controllers/admin_home_controller.dart';
import '../../product/controllers/product_controller.dart';

class AdminHomeBinding extends Bindings {

  @override
  void dependencies() {

    Get.lazyPut<AdminHomeController>(
      () => AdminHomeController(),
    );

    Get.lazyPut<DashboardController>(
      () => DashboardController(),
    );

    Get.lazyPut<ProductController>(
      () => ProductController(),
    );

  }

}