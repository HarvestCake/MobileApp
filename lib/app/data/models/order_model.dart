class OrderModel {
  final String id;

  final String status;

  final double total;

  final String paymentMethod;

  final String createdAt;

  OrderModel({
    required this.id,
    required this.status,
    required this.total,
    required this.paymentMethod,
    required this.createdAt,
  });

  factory OrderModel.fromJson(
      Map<String, dynamic> json) {
    return OrderModel(
      id: json["_id"] ?? "",

      status: json["status"] ?? "",

      total:
          (json["total"] as num).toDouble(),

      paymentMethod:
          json["payment_method"] ?? "",

      createdAt:
          json["created_at"] ?? "",
    );
  }
}