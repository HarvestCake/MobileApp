import 'package:flutter_test/flutter_test.dart';
import 'package:harvest/app/data/models/admin/user_model.dart';
import 'package:harvest/app/data/services/admin/user_service.dart';

void main() {
  group('UserService.parseUsers', () {
    test('parses direct user array response', () {
      final users = UserService.parseUsers([
        {
          'id': '1',
          'name': 'Alice',
          'email': 'alice@example.com',
          'phone': '0812',
          'role': 'user',
        },
      ]);

      expect(users, isA<List<AdminUserModel>>());
      expect(users.length, 1);
      expect(users.first.name, 'Alice');
    });

    test('parses wrapped data response', () {
      final users = UserService.parseUsers({
        'data': [
          {
            'id': '2',
            'name': 'Bob',
            'email': 'bob@example.com',
            'phone': '0813',
            'role': 'admin',
          },
        ],
      });

      expect(users.length, 1);
      expect(users.first.role, 'admin');
    });
  });
}
