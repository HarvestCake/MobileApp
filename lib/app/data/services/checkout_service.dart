import 'package:dio/dio.dart';

import '../provider/api_client.dart';
import 'auth_service.dart';

class CheckoutService {
  final Dio dio = ApiClient().dio;
  final AuthService authService = AuthService();

  Future<void> checkout({
    required String paymentMethod,
    required String address,
  }) async {
    final user = authService.currentUser;
    if (user == null) {
      throw Exception('User harus login untuk checkout');
    }

    await dio.post(
      "/checkout/",
      data: {
        "user_id": user.id,
        "payment_method": paymentMethod,
        "shipping_address": address,
        "address": address,
      },
    );
  }
}