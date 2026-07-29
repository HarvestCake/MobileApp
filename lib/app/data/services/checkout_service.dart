import 'package:dio/dio.dart';

import '../provider/api_client.dart';

class CheckoutService {
  final Dio dio = ApiClient().dio;

  Future<void> checkout({
    required String paymentMethod,
    required String address,
  }) async {
    await dio.post(
      "/checkout/",
      data: {
        "payment_method": paymentMethod,
        "address": address,
      },
    );
  }
}