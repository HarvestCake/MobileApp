import 'package:dio/dio.dart';
import 'package:harvest/app/data/models/admin/dashboard_model.dart';
import 'package:harvest/app/data/provider/api_client.dart';

class DashboardService {
  final Dio dio = ApiClient().dio;

  // Future<DashboardModel> getDashboard() async {

  //   final response =
  //       await dio.get("/dashboard");

  //   return DashboardModel.fromJson(
  //     response.data["data"],
  //   );
  // }
  Future<DashboardModel> getDashboard() async {

  print("REQUEST DASHBOARD");

  final response = await dio.get("/dashboard/");

  print(response.statusCode);
  print(response.data);

  return DashboardModel.fromJson(response.data);
}
}
