import 'package:flutter_test/flutter_test.dart';
import 'package:harvest/app/data/models/user_model.dart';

void main() {
  test('UserModel parses backend id and photo fields', () {
    final user = UserModel.fromJson({
      'id': 'abc123',
      'name': 'Alice',
      'email': 'alice@example.com',
      'photo': 'https://example.com/avatar.png',
    });

    expect(user.id, 'abc123');
    expect(user.name, 'Alice');
    expect(user.email, 'alice@example.com');
    expect(user.image, 'https://example.com/avatar.png');
  });
}
