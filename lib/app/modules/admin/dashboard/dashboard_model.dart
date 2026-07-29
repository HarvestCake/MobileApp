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

  factory DashboardModel.fromJson(Map<String,dynamic> json){

    final data = json["data"];

    return DashboardModel(

        totalUser: data["totalUser"],

        totalProduct: data["totalProduct"],

        totalCategory: data["totalCategory"],

        totalOrder: data["totalOrder"],

    );
  }
}