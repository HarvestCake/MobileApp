class OrderModel {
  final String id;
  final String userId;
  final List<dynamic> items;
  final double totalPrice;
  final String paymentMethod;
  final String shippingAddress;
  final String status;
  final DateTime createdAt;

  OrderModel({
    required this.id,
    required this.userId,
    required this.items,
    required this.totalPrice,
    required this.paymentMethod,
    required this.shippingAddress,
    required this.status,
    required this.createdAt,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json["id"]?.toString() ?? "",
      userId: json["user_id"]?.toString() ?? "",
      items: (json["items"] as List?) ?? [],
      totalPrice: (json["total_price"] as num?)?.toDouble() ?? 0,
      paymentMethod: json["payment_method"]?.toString() ?? "",
      shippingAddress: json["shipping_address"]?.toString() ?? "",
      status: json["status"]?.toString() ?? "Pending",
      createdAt: json["created_at"] != null
          ? DateTime.parse(json["created_at"])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "user_id": userId,
      "items": items,
      "total_price": totalPrice,
      "payment_method": paymentMethod,
      "shipping_address": shippingAddress,
      "status": status,
      "created_at": createdAt.toIso8601String(),
    };
  }
}