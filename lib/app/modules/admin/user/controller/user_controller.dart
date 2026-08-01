import 'package:get/get.dart';
import 'package:harvest/app/data/services/admin/user_service.dart';

import '../../../../data/models/admin/user_model.dart';
import '../../dashboard/controllers/dashboard_controller.dart';

class UserController extends GetxController {
  final UserService service = UserService();

  var isLoading = true.obs;

  RxList<AdminUserModel> users = <AdminUserModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadUsers();
  }

  /// ==========================
  /// GET ALL USER
  /// ==========================

  Future<void> loadUsers() async {
    try {
      isLoading.value = true;

      users.value = await service.getUsers();
    } catch (e, s) {
        print(e);
        print(s);

        Get.snackbar(
          "Error",
          e.toString(),
        );
      
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _refreshDashboard() async {
    if (!Get.isRegistered<DashboardController>()) {
      return;
    }

    try {
      await Get.find<DashboardController>().loadDashboard();
    } catch (_) {}
  }

  Future<void> createUser({
    required String name,
    required String email,
    required String password,
    String phone = '',
    String role = 'user',
  }) async {
    try {
      await service.createUser(
        name: name,
        email: email,
        password: password,
        phone: phone,
        role: role,
      );

      await loadUsers();
      await _refreshDashboard();

      Get.snackbar(
        'Berhasil',
        'User berhasil ditambahkan',
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal menambah user',
      );
    }
  }

  /// ==========================
  /// UPDATE ROLE
  /// ==========================

  Future<void> changeRole(
    String id,
    String role,
  ) async {
    try {
      await service.updateRole(
        id,
        role,
      );

      final index =
          users.indexWhere((e) => e.id == id);

      if (index != -1) {
        users[index] = AdminUserModel(
          id: users[index].id,
          name: users[index].name,
          email: users[index].email,
          phone: users[index].phone,
          role: role,
        );

        users.refresh();
      }

      await _refreshDashboard();

      Get.snackbar(
        "Berhasil",
        "Role berhasil diperbarui",
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        "Gagal mengubah role",
      );
    }
  }

  /// ==========================
  /// DELETE USER
  /// ==========================

  Future<void> deleteUser(
    String id,
  ) async {
    try {
      await service.deleteUser(id);

      users.removeWhere(
        (e) => e.id == id,
      );

      await _refreshDashboard();

      Get.snackbar(
        "Berhasil",
        "User berhasil dihapus",
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        "Gagal menghapus user",
      );
    }
  }

  /// ==========================
  /// REFRESH
  /// ==========================

  Future<void> refreshData() async {
    await loadUsers();
  }
}