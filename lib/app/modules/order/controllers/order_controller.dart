import 'package:get/get.dart';

import '../../../data/models/order_model.dart';
import '../../../data/services/order_services.dart';

class UserOrderController extends GetxController {
  final OrderService orderService =
      OrderService();

  final orders = <OrderModel>[].obs;

  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();

    loadOrders();
  }

  Future<void> loadOrders() async {
    try {
      isLoading.value = true;

      orders.assignAll(
        await orderService.getOrders(),
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshOrder() async {
    await loadOrders();
  }

  Future<OrderModel> detail(
      String id) async {
    return await orderService.getDetail(id);
  }
}