import 'dart:async';

import 'package:get/get.dart';
import 'package:harvest/app/routes/app_pages.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();

    print("Controller dibuat");
  }

  @override
  void onReady() {
    super.onReady();

    print("Controller Ready");

    Future.delayed(const Duration(seconds: 3), () {
      print("Navigasi");
      Get.offAllNamed(Routes.MAIN_NAVIGATION);
    });
  }
}
