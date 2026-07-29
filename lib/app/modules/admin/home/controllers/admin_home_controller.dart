import 'package:get/get.dart';

class AdminHomeController extends GetxController {

  final selectedIndex = 0.obs;

  void changeMenu(int index){
    selectedIndex.value = index;
  }

}