import 'package:get/get.dart';
import 'package:harvest/app/data/models/admin/product_model.dart';
import 'package:harvest/app/data/services/admin/product_service.dart';
import 'package:harvest/app/modules/admin/dashboard/controllers/dashboard_controller.dart';
import 'package:harvest/app/routes/app_pages.dart';

class ProductController extends GetxController {

  final ProductService service =
      ProductService();

  var isLoading = true.obs;

  RxList<ProductModel> products =
      <ProductModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadProducts();
  }

  void addProduct() {
    Get.toNamed(Routes.PRODUCT_FORM)?.then((_) {
      loadProducts();
    });
  }

  void editProduct(ProductModel product) {
    Get.toNamed(
      Routes.PRODUCT_FORM,
      arguments: product,
    )?.then((_) {
      loadProducts();
    });
  }

  Future<void> loadProducts() async {
    isLoading.value = true;

    try {
      final result = await service.getProducts();
      products.assignAll(result);
    } catch (_) {
      products.clear();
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

  Future<void> deleteProduct(String id) async {
    await service.deleteProduct(id);

    await loadProducts();
    await _refreshDashboard();

    Get.snackbar(
      'Berhasil',
      'Produk berhasil dihapus',
    );
  }

}
