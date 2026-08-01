import 'package:get/get.dart';

import '../../../../data/models/admin/order_model.dart';
import '../../../../data/services/admin/order_service.dart';
import '../../dashboard/controllers/dashboard_controller.dart';

class OrderController extends GetxController {
  final OrderService service = OrderService();

  var isLoading = true.obs;

  RxList<OrderModel> orders = <OrderModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadOrders();
  }

  /// ==========================
  /// GET ALL ORDER
  /// ==========================

  Future<void> loadOrders() async {
    try {
      isLoading.value = true;

      orders.value = await service.getOrders();
    } catch (e) {
      Get.snackbar(
        "Error",
        "Gagal mengambil data order",
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// ==========================
  /// REFRESH DASHBOARD
  /// ==========================

  Future<void> _refreshDashboard() async {
    if (!Get.isRegistered<DashboardController>()) {
      return;
    }

    try {
      await Get.find<DashboardController>().loadDashboard();
    } catch (_) {}
  }

  /// ==========================
  /// UPDATE STATUS
  /// ==========================

  Future<void> changeStatus(
    String id,
    String status,
  ) async {
    try {
      await service.updateStatus(
        id,
        status,
      );

      final index = orders.indexWhere(
        (e) => e.id == id,
      );

      if (index != -1) {
        final old = orders[index];

        orders[index] = OrderModel(
          id: old.id,
          userId: old.userId,
          items: old.items,
          totalPrice: old.totalPrice,
          paymentMethod: old.paymentMethod,
          shippingAddress: old.shippingAddress,
          status: status,
          createdAt: old.createdAt,
        );

        orders.refresh();
      }

      await _refreshDashboard();

      Get.snackbar(
        "Berhasil",
        "Status order berhasil diperbarui",
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        "Gagal mengubah status",
      );
    }
  }

  /// ==========================
  /// DELETE ORDER
  /// ==========================

  Future<void> deleteOrder(
    String id,
  ) async {
    try {
      await service.deleteOrder(id);

      orders.removeWhere(
        (e) => e.id == id,
      );

      await _refreshDashboard();

      Get.snackbar(
        "Berhasil",
        "Order berhasil dihapus",
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        "Gagal menghapus order",
      );
    }
  }

  /// ==========================
  /// REFRESH
  /// ==========================

  Future<void> refreshData() async {
    await loadOrders();
  }
}