import 'product_model.dart';

class CartModel {
  final String id;

  final String product_id;

  final int quantity;

  final double subtotal;

  CartModel({
    required this.id,
    required this.product_id,
    required this.quantity,
    required this.subtotal,
  });

  factory CartModel.fromJson(
      Map<String, dynamic> json) {
    final rawId = json["id"] ?? json["_id"] ?? "";

    return CartModel(
      id: rawId.toString(),

      product_id: json["product_id"] ?? json["product"]["id"] ?? "",

      quantity: json["quantity"],

      subtotal:
          (json["subtotal"] as num).toDouble(),
    );
  }
} 