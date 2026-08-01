import 'package:get/get.dart';
import 'package:harvest/app/modules/order/controllers/order_controller.dart';
import 'package:harvest/app/modules/checkout/controllers/checkout_controller.dart';

import '../../cart/controllers/cart_controller.dart';
import '../../favorite/controllers/favorite_controller.dart';
import '../../home/controllers/home_controller.dart';
import '../../profile/controllers/profile_controller.dart';
import '../controllers/main_navigation_controller.dart';

class MainNavigationBinding extends Bindings {
  @override
  void dependencies() {
    print("Binding MainNavigation");

    Get.put(MainNavigationController());

    Get.put(HomeController());

    Get.put(FavoriteController());

    Get.put(CartController());

    Get.put(ProfileController());

  }
}
