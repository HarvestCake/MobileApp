import 'package:dio/dio.dart';

import '../models/category_model.dart';
import '../provider/api_client.dart';

class CategoryService {
  final Dio dio = ApiClient().dio;

  Future<List<CategoryModel>> getCategories() async {
    final response = await dio.get("/categories");

    return (response.data as List)
        .map((e) => CategoryModel.fromJson(e))
        .toList();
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