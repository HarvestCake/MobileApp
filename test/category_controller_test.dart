import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:harvest/app/modules/admin/category/controllers/category_controller.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('buildCategoryRequest sends a JSON-compatible payload with name and icon', () async {
    final controller = CategoryController();
    final tempDir = Directory.systemTemp.createTempSync();
    final imagePath = '${tempDir.path}/test.png';
    File(imagePath).writeAsBytesSync([137, 80, 78, 71, 13, 10, 26, 10]);

    final payload = await controller.buildCategoryRequest(
      name: 'Bakery',
      imageFile: XFile(imagePath),
    );

    expect(payload['name'], 'Bakery');
    expect(payload['icon'], isA<String>());
    expect(payload['icon'].toString().startsWith('data:image/png;base64,'), isTrue);

    tempDir.deleteSync(recursive: true);
  });
}
