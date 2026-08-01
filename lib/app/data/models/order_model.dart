class OrderModel {
  final String id;
  final String status;
  final double total;
  final String paymentMethod;
  final String shippingAddress;
  final List<dynamic> items;
  final String createdAt;

  OrderModel({
    required this.id,
    required this.status,
    required this.total,
    required this.paymentMethod,
    required this.shippingAddress,
    required this.items,
    required this.createdAt,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: (json["id"] ?? json["_id"] ?? "").toString(),
      status: (json["status"] ?? "").toString(),
      total: _parseTotal(json),
      paymentMethod: (json["payment_method"] ?? "").toString(),
      shippingAddress: (json["shipping_address"] ?? json["address"] ?? "").toString(),
      items: _parseItems(json),
      createdAt: (json["created_at"] ?? json["createdAt"] ?? "").toString(),
    );
  }

  static double _parseTotal(Map<String, dynamic> json) {
    final value = json["total_price"] ?? json["total"] ?? json["grand_total"];

    if (value is num) {
      return value.toDouble();
    }

    if (value is String) {
      return double.tryParse(value.replaceAll(RegExp(r"[^0-9\.,]"), "")) ?? 0.0;
    }

    return 0.0;
  }

  static List<dynamic> _parseItems(Map<String, dynamic> json) {
    final itemsCandidate = json["items"] ?? json["order_items"] ?? json["products"] ?? json["cart_items"];

    if (itemsCandidate is List) {
      return itemsCandidate;
    }

    if (itemsCandidate is Map) {
      return itemsCandidate.values.toList();
    }

    return [];
  }
}
