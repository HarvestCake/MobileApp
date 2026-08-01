import 'package:dio/dio.dart';

import '../../models/admin/category_model.dart';
import '../../provider/api_client.dart';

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

  Future<void> createCategory(Map<String, dynamic> body) async {
    await dio.post(
      '/categories/',
      data: body,
      options: Options(contentType: Headers.jsonContentType),
    );
  }

  Future<void> updateCategory(String id, Map<String, dynamic> body) async {
    await dio.put(
      '/categories/$id',
      data: body,
      options: Options(contentType: Headers.jsonContentType),
    );
  }

  Future<void> deleteCategory(String id) async {
    await dio.delete('/categories/$id');
  }
}