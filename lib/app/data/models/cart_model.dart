import 'product_model.dart';

class CartModel {
  final String id;

  final ProductModel product;

  final int quantity;

  final double subtotal;

  CartModel({
    required this.id,
    required this.product,
    required this.quantity,
    required this.subtotal,
  });

  factory CartModel.fromJson(
      Map<String, dynamic> json) {
    return CartModel(
      id: json["_id"] ?? "",

      product: ProductModel.fromJson(
        json["product"],
      ),

      quantity: json["quantity"],

      subtotal:
          (json["subtotal"] as num).toDouble(),
    );
  }
} 