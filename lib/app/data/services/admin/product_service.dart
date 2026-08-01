import 'package:dio/dio.dart';
import 'package:harvest/app/data/models/admin/product_model.dart';
import 'package:harvest/app/data/provider/api_client.dart';

class ProductService {
  final Dio dio = ApiClient().dio;

  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await dio.get("/products/");

      final payload = response.data is Map<String, dynamic>
          ? (response.data['data'] ?? response.data)
          : response.data;

      if (payload is List) {
        return payload
            .map((e) => ProductModel.fromJson(Map<String, dynamic>.from(e)))
            .toList();
      }

      return [];
    } on DioException catch (_) {
      return [];
    }
  }

  Future<void> deleteProduct(String id) async {
    try {
      await dio.delete("/products/$id");
    } on DioException catch (_) {
      // ignore
    }
  }

  Future<void> createProduct(FormData formData) async {
    try {
      await dio.post(
        "/products/",
        data: formData,
      );
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(e.response?.data?.toString() ?? 'Server error');
      }
      rethrow;
    }
  }

  Future<void> updateProduct(String id, FormData formData) async {
    try {
      await dio.put(
        "/products/$id",
        data: formData,
      );
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(e.response?.data?.toString() ?? 'Server error');
      }
      rethrow;
    }
  }
}