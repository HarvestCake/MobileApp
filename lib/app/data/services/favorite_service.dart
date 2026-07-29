import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';

import '../models/favorite_model.dart';
import '../provider/api_client.dart';

class FavoriteService {
  final Dio dio = ApiClient().dio;
  final GetStorage storage = GetStorage();

  String? get currentUserId {
    final userJson = storage.read("user");

    if (userJson is Map) {
      return (userJson["id"] ?? userJson["_id"])?.toString();
    }

    return null;
  }

  Future<List<FavoriteModel>> getFavorites() async {
    final userId = currentUserId;

    if (userId == null || userId.isEmpty) {
      return [];
    }

    final response = await dio.get("/favorite/$userId");
    final payload = response.data;
    final items = payload is Map ? payload["data"] : payload;

    if (items is! List) {
      return [];
    }

    return items
        .whereType<Map>()
        .map((e) => FavoriteModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<void> addFavorite(String productId) async {
    final userId = currentUserId;

    if (userId == null || userId.isEmpty) {
      return;
    }

    await dio.post(
      "/favorite",
      data: {
        "user_id": userId,
        "product_id": productId,
      },
    );
  }

  Future<void> removeFavorite(String productId) async {
    final userId = currentUserId;

    if (userId == null || userId.isEmpty) {
      return;
    }

    await dio.delete("/favorite/$userId/$productId");
  }

  Future<bool> isFavorite(String productId) async {
    final userId = currentUserId;

    if (userId == null || userId.isEmpty) {
      return false;
    }

    final response = await dio.get(
      "/favorite/check/$userId/$productId",
    );
    final payload = response.data;

    if (payload is Map) {
      return payload["is_favorite"] ?? false;
    }

    return false;
  }
}