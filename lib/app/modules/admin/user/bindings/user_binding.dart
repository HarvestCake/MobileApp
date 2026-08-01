import 'package:get/get.dart';
import 'package:harvest/app/modules/admin/user/controller/user_controller.dart';


class UserBinding extends Bindings {

  @override
  void dependencies() {

    Get.lazyPut<UserController>(
      () => UserController(),
    );

  }

}