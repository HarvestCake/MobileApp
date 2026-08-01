import 'package:flutter_test/flutter_test.dart';
import 'package:harvest/app/data/models/login_response.dart';

void main() {
  test('parses login response when token is returned at top level', () {
    final response = LoginResponse.fromJson({
      'status': true,
      'message': 'Login berhasil',
      'access_token': 'abc123',
      'token_type': 'bearer',
    });

    expect(response.accessToken, 'abc123');
    expect(response.tokenType, 'bearer');
  });
}
