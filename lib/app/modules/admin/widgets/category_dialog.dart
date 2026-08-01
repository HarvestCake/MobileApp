import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../data/models/admin/category_model.dart';
import '../category/controllers/category_controller.dart';

class CategoryDialog extends StatefulWidget {
  final CategoryModel? category;

  const CategoryDialog({
    super.key,
    this.category,
  });

  @override
  State<CategoryDialog> createState() => _CategoryDialogState();
}

class _CategoryDialogState extends State<CategoryDialog> {
  final controller = Get.find<CategoryController>();
  final nameController = TextEditingController();
  final ImagePicker _imagePicker = ImagePicker();

  XFile? selectedImageFile;
  String? previewIconUrl;

  @override
  void initState() {
    super.initState();
    if (widget.category != null) {
      nameController.text = widget.category!.name;
      previewIconUrl = widget.category!.icon;
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await _imagePicker.pickImage(source: source, imageQuality: 85);
    if (pickedFile == null) return;

    setState(() {
      selectedImageFile = pickedFile;
      previewIconUrl = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.category == null ? 'Tambah Category' : 'Edit Category'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Nama kategori',
                prefixIcon: Icon(Icons.category_outlined),
              ),
            ),
            const SizedBox(height: 15),
            Container(
              height: 140,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.grey.shade100,
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: _buildPreview(),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickImage(ImageSource.gallery),
                    icon: const Icon(Icons.photo_library_outlined),
                    label: const Text('Galeri'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _pickImage(ImageSource.camera),
                    icon: const Icon(Icons.camera_alt_outlined),
                    label: const Text('Kamera'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: const Text('Batal'),
        ),
        ElevatedButton(
          onPressed: () async {
            final category = CategoryModel(
              id: widget.category?.id ?? '',
              name: nameController.text,
              icon: previewIconUrl ?? '',
            );

            final bool success;
            if (widget.category == null) {
              success = await controller.createCategory(category, imageFile: selectedImageFile);
            } else {
              success = await controller.updateCategory(category, imageFile: selectedImageFile);
            }

            if (success && mounted) {
              Get.back();
            }
          },
          child: const Text('Simpan'),
        ),
      ],
    );
  }

  Widget _buildPreview() {
    if (selectedImageFile != null) {
      return Image.file(
        File(selectedImageFile!.path),
        fit: BoxFit.cover,
      );
    }

    if (previewIconUrl != null && previewIconUrl!.isNotEmpty) {
      if (previewIconUrl!.startsWith('data:image')) {
        try {
          final encoded = previewIconUrl!.split(',').last;
          final bytes = base64Decode(encoded);
          return Image.memory(bytes, fit: BoxFit.cover);
        } catch (_) {
          return const Center(child: Icon(Icons.broken_image_outlined));
        }
      }

      return Image.network(
        previewIconUrl!,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => const Center(child: Icon(Icons.broken_image_outlined)),
      );
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.image_outlined, size: 36),
          SizedBox(height: 6),
          Text('Pilih gambar kategori'),
        ],
      ),
    );
  }
}