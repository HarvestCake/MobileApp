class DashboardModel {
  final int totalUser;
  final int totalProduct;
  final int totalCategory;
  final int totalOrder;

  DashboardModel({
    required this.totalUser,
    required this.totalProduct,
    required this.totalCategory,
    required this.totalOrder,
  });

  factory DashboardModel.fromJson(dynamic json) {
    if (json is! Map<String, dynamic>) {
      return DashboardModel(
        totalUser: 0,
        totalProduct: 0,
        totalCategory: 0,
        totalOrder: 0,
      );
    }

    int readInt(List<String> keys) {
      for (final key in keys) {
        final value = json[key];
        if (value is int) {
          return value;
        }
        if (value is String) {
          return int.tryParse(value) ?? 0;
        }
      }
      return 0;
    }

    return DashboardModel(
      totalUser: readInt(["totalUser", "total_user", "total_users"]),
      totalProduct: readInt(["totalProduct", "total_product", "total_products"]),
      totalCategory: readInt(["totalCategory", "total_category", "total_categories"]),
      totalOrder: readInt(["totalOrder", "total_order", "total_orders"]),
    );
  }
}