import 'package:get/get.dart';

class MainNavigationController extends GetxController {
  final selectedIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();

    final index = Get.arguments;

    if (index is int) {
      selectedIndex.value = index;
    }
  }

  void changePage(int index) {
    selectedIndex.value = index;
  }
}