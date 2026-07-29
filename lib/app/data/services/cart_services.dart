import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';

import '../models/cart_model.dart';
import '../provider/api_client.dart';

class CartService {
  final Dio dio = ApiClient().dio;
  final GetStorage storage = GetStorage();

  String? get currentUserId {
    final userJson = storage.read("user");

    if (userJson is Map) {
      return (userJson["id"] ?? userJson["_id"])?.toString();
    }

    return null;
  }

  Future<List<CartModel>> getCart() async {
    final userId = currentUserId;

    if (userId == null || userId.isEmpty) {
      return [];
    }

    final response = await dio.get("/cart/$userId");
    final payload = response.data;
    final items = payload is Map ? payload["data"] : payload;

    if (items is! List) {
      return [];
    }

    return items
        .whereType<Map>()
        .map((e) => CartModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<void> addToCart({
    required String productId,
    int quantity = 1,
  }) async {
    final userId = currentUserId;

    if (userId == null || userId.isEmpty) {
      return;
    }

    await dio.post(
      "/cart",
      data: {
        "user_id": userId,
        "product_id": productId,
        "quantity": quantity,
      },
    );
  }

  Future<void> updateQuantity({
    required String cartId,
    required int quantity,
  }) async {
    await dio.put(
      "/cart/$cartId",
      queryParameters: {
        "quantity": quantity,
      },
    );
  }

  Future<void> removeItem(String cartId) async {
    await dio.delete("/cart/$cartId");
  }

  Future<double> getTotal() async {
    final userId = currentUserId;

    if (userId == null || userId.isEmpty) {
      return 0;
    }

    final response = await dio.get("/cart/total/$userId");
    final payload = response.data;
    final total = payload is Map ? payload["total_price"] ?? payload["total"] : null;

    if (total is num) {
      return total.toDouble();
    }

    return 0;
  }

  Future<int> getCount() async {
    final userId = currentUserId;

    if (userId == null || userId.isEmpty) {
      return 0;
    }

    final response = await dio.get("/cart/count/$userId");
    final payload = response.data;
    final count = payload is Map ? payload["count"] : null;

    if (count is int) {
      return count;
    }

    if (count is num) {
      return count.toInt();
    }

    return 0;
  }

  Future<void> clearCart() async {
    final userId = currentUserId;

    if (userId == null || userId.isEmpty) {
      return;
    }

    await dio.delete("/cart/clear/$userId");
  }
}