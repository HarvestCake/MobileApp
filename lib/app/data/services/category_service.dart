import 'package:dio/dio.dart';

import '../models/category_model.dart';
import '../provider/api_client.dart';

class CategoryService {
  final Dio dio = ApiClient().dio;

  Future<List<CategoryModel>> getCategories() async {
    final response = await dio.get('/categories/');

    final payload = response.data is Map<String, dynamic>
        ? (response.data['data'] ?? response.data)
        : response.data;

    if (payload is List) {
      return payload
          .whereType<Map>()
          .map((e) => CategoryModel.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    }

    if (payload is Map<String, dynamic>) {
      return [CategoryModel.fromJson(payload)];
    }

    return [];
  }

  Future<CategoryModel> getCategory(String id) async {
    final response = await dio.get(
      "/categories/$id",
    );

    return CategoryModel.fromJson(
      response.data,
    );
  }
}