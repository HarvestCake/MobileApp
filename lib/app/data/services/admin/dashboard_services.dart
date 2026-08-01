import 'package:dio/dio.dart';
import 'package:harvest/app/data/models/admin/dashboard_model.dart';
import 'package:harvest/app/data/provider/api_client.dart';


class DashboardService {
  final Dio dio = ApiClient().dio;

  Future<DashboardModel> getDashboard() async {
    final response = await dio.get('/dashboard/');

    final payload = response.data is Map<String, dynamic>
        ? (response.data['data'] ?? response.data)
        : response.data;

    return DashboardModel.fromJson(payload);
  }
}