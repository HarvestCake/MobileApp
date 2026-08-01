import 'package:dio/dio.dart';

import '../models/product_model.dart';
import '../provider/api_client.dart';

class ProductService {
  final Dio dio = ApiClient().dio;

  Future<List<ProductModel>> getProducts() async {
  final response = await dio.get("/products");

  print("==================");
  print(response.requestOptions.uri);
  print(response.statusCode);
  print(response.data);
  print("==================");

  return (response.data["data"] as List)
      .map((e) => ProductModel.fromJson(e))
      .toList();
}

  Future<ProductModel> getProduct(String id) async {
    final response = await dio.get(
      "/products/$id",
    );

    return ProductModel.fromJson(
      response.data["data"],
    );
  }

  Future<List<ProductModel>> getPopularProducts() async {
    final response = await dio.get(
      "/products/popular/list",
    );

    return (response.data as List)
        .map((e) => ProductModel.fromJson(e))
        .toList();
  }

  Future<List<ProductModel>> getNewArrival() async {
    final response = await dio.get(
      "/products/new/list",
    );

    return (response.data as List)
        .map((e) => ProductModel.fromJson(e))
        .toList();
  }

  Future<List<ProductModel>> search(
      String keyword) async {
    final encoded = Uri.encodeComponent(keyword.trim());
    final response = await dio.get(
      "/products/search/$encoded",
    );

    return (response.data as List)
        .map((e) => ProductModel.fromJson(e))
        .toList();
  }

  Future<List<ProductModel>> byCategory(
      String categoryId) async {
    final response = await dio.get(
      "/products/category/$categoryId",
    );

    return (response.data as List)
        .map((e) => ProductModel.fromJson(e))
        .toList();
  }
}