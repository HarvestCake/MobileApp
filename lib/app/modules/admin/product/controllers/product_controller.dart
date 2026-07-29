import 'package:get/get.dart';
import 'package:harvest/app/data/models/admin/product_model.dart';
import 'package:harvest/app/data/services/admin/product_service.dart';

class ProductController extends GetxController {

  final ProductService service =
      ProductService();

  var isLoading = true.obs;

  RxList<ProductModel> products =
      <ProductModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    print("PRODUCT CONTROLLER INIT");
    loadProducts();
  }

  Future<void> loadProducts() async {

    isLoading.value = true;

    products.value =
        (await service.getProducts()).cast<ProductModel>();

    isLoading.value = false;
  }

  Future<void> deleteProduct(
      String id) async {

    await service.deleteProduct(id);

    await loadProducts();

    Get.snackbar(
      "Berhasil",
      "Produk berhasil dihapus",
    );
  }

}