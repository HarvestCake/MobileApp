import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../data/models/admin/banner_model.dart';
import '../banner/controllers/banner_controller.dart';

class BannerDialog extends StatefulWidget {
  final BannerModel? banner;

  const BannerDialog({super.key, this.banner});

  @override
  State<BannerDialog> createState() => _BannerDialogState();
}

class _BannerDialogState extends State<BannerDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _subtitleController = TextEditingController();
  final ImagePicker _imagePicker = ImagePicker();
  final BannerController controller = Get.find<BannerController>();

  String? selectedImagePath;

  @override
  void initState() {
    super.initState();
    if (widget.banner != null) {
      _titleController.text = widget.banner!.title;
      _subtitleController.text = widget.banner!.subtitle;
      selectedImagePath = widget.banner!.image;
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await _imagePicker.pickImage(source: source, imageQuality: 85);
    if (pickedFile == null) return;

    setState(() {
      selectedImagePath = pickedFile.path;
    });
  }

  Widget _buildImagePreview() {
    if (selectedImagePath != null && selectedImagePath!.isNotEmpty) {
      final uri = Uri.tryParse(selectedImagePath!);
      if (uri != null && uri.hasScheme) {
        return Image.network(
          selectedImagePath!,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => const Center(child: Icon(Icons.broken_image_outlined)),
        );
      }

      return Image.file(
        File(selectedImagePath!),
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => const Center(child: Icon(Icons.broken_image_outlined)),
      );
    }

    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.image_outlined, size: 36),
          SizedBox(height: 6),
          Text('Pilih gambar banner'),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.banner == null ? 'Tambah Banner' : 'Edit Banner'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 160,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: _buildImagePreview(),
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
              const SizedBox(height: 12),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Judul banner',
                  prefixIcon: Icon(Icons.title_outlined),
                ),
                validator: (value) => (value == null || value.trim().isEmpty) ? 'Judul wajib diisi' : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _subtitleController,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Subtitle',
                  prefixIcon: Icon(Icons.notes_outlined),
                ),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Maksimal 5 banner aktif',
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Get.back(), child: const Text('Batal')),
        ElevatedButton(
          onPressed: () async {
            if (!_formKey.currentState!.validate()) return;
            if ((selectedImagePath == null || selectedImagePath!.isEmpty) && (widget.banner?.image ?? '').isEmpty) {
              Get.snackbar('Validasi', 'Pilih gambar banner terlebih dahulu');
              return;
            }

            final success = await controller.saveBanner(
              existing: widget.banner,
              title: _titleController.text.trim(),
              subtitle: _subtitleController.text.trim(),
              imagePath: selectedImagePath ?? widget.banner?.image ?? '',
            );

            if (success && mounted) {
              Get.back();
            }
          },
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}
