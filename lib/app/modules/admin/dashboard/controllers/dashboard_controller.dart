import 'package:get/get.dart';
import 'package:harvest/app/data/models/admin/dashboard_model.dart';
import 'package:harvest/app/data/services/admin/dashboard_services.dart';

class DashboardController extends GetxController {

  final DashboardService service = DashboardService();

  var isLoading = true.obs;

  Rxn<DashboardModel> dashboard = Rxn<DashboardModel>();

  @override
  void onInit() {
    super.onInit();
    loadDashboard();
  }

  Future<void> loadDashboard() async {
    isLoading.value = true;

    dashboard.value = await service.getDashboard();

    isLoading.value = false;
  }

}