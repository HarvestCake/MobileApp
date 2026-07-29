import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';

import '../models/order_model.dart';
import '../provider/api_client.dart';

class OrderService {
  final Dio dio = ApiClient().dio;
  final GetStorage storage = GetStorage();

  String? get currentUserId {
    final userJson = storage.read("user");

    if (userJson is Map) {
      return (userJson["id"] ?? userJson["_id"])?.toString();
    }

    return null;
  }

  Future<List<OrderModel>> getOrders() async {
    final userId = currentUserId;

    if (userId == null || userId.isEmpty) {
      return [];
    }

    final response = await dio.get("/orders/$userId");
    final payload = response.data;
    final items = payload is Map ? payload["data"] : payload;

    if (items is! List) {
      return [];
    }

    return items
        .whereType<Map>()
        .map((e) => OrderModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<OrderModel> getDetail(String id) async {
    final response = await dio.get("/orders/detail/$id");

    return OrderModel.fromJson(response.data);
  }
}