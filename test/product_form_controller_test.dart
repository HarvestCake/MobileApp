import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:harvest/app/modules/admin/product_form/controllers/product_form_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('ProductFormController image payload', () {
    test('builds multipart form-data when a file is selected', () async {
      final controller = ProductFormController();
      controller.image.text = 'https://example.com/old.jpg';
      controller.imageBytes.value = Uint8List.fromList([1, 2, 3, 4]);

      final tempDir = await Directory.systemTemp.createTemp();
      final tempFile = File('${tempDir.path}/product.png')..writeAsBytesSync([1, 2, 3, 4]);
      controller.selectedImageFile = XFile(tempFile.path, name: 'product.png');

      final formData = await controller.buildFormData(
        priceValue: 12000,
        stockValue: 10,
      );

      expect(formData.files, isNotEmpty);
      expect(formData.fields.any((field) => field.key == 'name'), isTrue);
      await tempDir.delete(recursive: true);
    });

    test('keeps the existing URL when no new file is selected', () async {
      final controller = ProductFormController();
      controller.image.text = 'https://example.com/existing.jpg';
      controller.imageBytes.value = null;
      controller.selectedImageFile = null;

      final formData = await controller.buildFormData(
        priceValue: 12000,
        stockValue: 10,
      );

      final imageField = formData.fields.firstWhere((field) => field.key == 'image');
      expect(imageField.value, 'https://example.com/existing.jpg');
    });
  });
}
