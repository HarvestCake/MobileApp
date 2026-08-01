import 'package:dio/dio.dart';

import '../../models/admin/order_model.dart';
import '../../provider/api_client.dart';

class OrderService {
  final Dio dio = ApiClient().dio;

  Future<List<OrderModel>> getOrders() async {
    final response = await dio.get("/orders/");

    final payload = response.data["data"] as List;

    return payload
        .map(
          (e) => OrderModel.fromJson(
            Map<String, dynamic>.from(e),
          ),
        )
        .toList();
  }

  Future<OrderModel> getDetail(String id) async {
    final response = await dio.get(
      "/orders/detail/$id",
    );

    return OrderModel.fromJson(
      response.data["data"],
    );
  }

  Future<void> updateStatus(
    String id,
    String status,
  ) async {
    await dio.put(
      "/orders/$id",
      queryParameters: {
        "status": status,
      },
    );
  }

  Future<void> deleteOrder(
    String id,
  ) async {
    await dio.delete(
      "/orders/$id",
    );
  }
}