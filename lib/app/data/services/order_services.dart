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
    final rawItems = _findFirstList(payload);

    if (rawItems is List) {
      return rawItems
          .whereType<Map>()
          .map((e) => OrderModel.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    }

    final rawOrder = _findFirstOrder(payload);

    if (rawOrder is Map) {
      return [OrderModel.fromJson(Map<String, dynamic>.from(rawOrder))];
    }

    return [];
  }

  dynamic _findFirstList(dynamic value) {
    if (value is List) {
      return value;
    }

    if (value is Map) {
      for (final entry in value.entries) {
        final nested = _findFirstList(entry.value);
        if (nested is List) {
          return nested;
        }
      }
    }

    return null;
  }

  dynamic _findFirstOrder(dynamic value) {
    if (value is Map && _isOrderMap(value)) {
      return value;
    }

    if (value is Map) {
      for (final entry in value.entries) {
        final nested = _findFirstOrder(entry.value);
        if (nested is Map && _isOrderMap(nested)) {
          return nested;
        }
      }
    }

    return null;
  }

  bool _isOrderMap(Map<dynamic, dynamic> map) {
    return map.containsKey("id") || map.containsKey("_id");
  }

  Future<OrderModel> getDetail(String id) async {
    final response = await dio.get("/orders/detail/$id");

    return OrderModel.fromJson(response.data);
  }
}