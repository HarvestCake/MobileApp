import 'package:get/get.dart';

class MainNavigationController extends GetxController {
  final selectedIndex = 0.obs;

  void changePage(int index) {
    selectedIndex.value = index;
  }

  void goToHome() {
    selectedIndex.value = 0;
  }

  void goToFavorite() {
    selectedIndex.value = 1;
  }

  void goToCart() {
    selectedIndex.value = 2;
  }

  void goToProfile() {
    selectedIndex.value = 3;
  }
}