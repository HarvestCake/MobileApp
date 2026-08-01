import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:harvest/app/theme/app_colors.dart';
import 'package:harvest/app/theme/app_text_style.dart';
import '../controllers/product_form_controller.dart';

class ProductFormView extends GetView<ProductFormController> {
  const ProductFormView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.primary,
        elevation: 0,
        title: Obx(() => Text(controller.isEdit.value ? 'Edit Produk' : 'Tambah Produk')),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoadingCategories.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeroCard(context),
                const SizedBox(height: 12),
                _buildInfoCard(context),
                const SizedBox(height: 12),
                _buildPricingCard(context),
                const SizedBox(height: 12),
                _buildMediaCard(context),
                const SizedBox(height: 12),
                _buildToggleCard(),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () async {
                    if (controller.formKey.currentState!.validate()) {
                      await controller.saveProduct();
                    }
                  },
                  icon: const Icon(Icons.save_outlined),
                  label: Obx(() => Text(controller.isEdit.value ? 'Simpan Perubahan' : 'Simpan Produk')),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildHeroCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Siapkan produk baru', style: AppTextStyle.heading.copyWith(color: AppColors.primary)),
          const SizedBox(height: 6),
          Text(
            'Tambahkan foto langsung dari galeri atau kamera agar produk lebih menarik dan mudah dikenali.',
            style: AppTextStyle.body.copyWith(color: AppColors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Informasi Produk', style: AppTextStyle.heading),
          const SizedBox(height: 12),
          TextFormField(
            controller: controller.name,
            decoration: const InputDecoration(
              labelText: 'Nama Produk',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.inventory_2_outlined),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Nama produk wajib diisi';
              }
              if (value.trim().length < 3) {
                return 'Nama produk minimal 3 karakter';
              }
              return null;
            },
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: controller.description,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: 'Deskripsi',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.description_outlined),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Deskripsi wajib diisi';
              }
              if (value.trim().length < 10) {
                return 'Deskripsi minimal 10 karakter';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPricingCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Harga & Stok', style: AppTextStyle.heading),
          const SizedBox(height: 12),
          TextFormField(
            controller: controller.price,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Harga',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.attach_money_outlined),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Harga wajib diisi';
              }
              final parsed = int.tryParse(value);
              if (parsed == null || parsed <= 0) {
                return 'Harga harus lebih dari 0';
              }
              return null;
            },
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: controller.stock,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Stok',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.store_outlined),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Stok wajib diisi';
              }
              final parsed = int.tryParse(value);
              if (parsed == null || parsed < 0) {
                return 'Stok tidak boleh negatif';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMediaCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Foto & Kategori', style: AppTextStyle.heading),
          const SizedBox(height: 12),
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.primary.withOpacity(0.15)),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: _buildImagePreview(),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => controller.pickImage(ImageSource.gallery),
                  icon: const Icon(Icons.photo_library_outlined),
                  label: const Text('Galeri'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.primary),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => controller.pickImage(ImageSource.camera),
                  icon: const Icon(Icons.camera_alt_outlined),
                  label: const Text('Kamera'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ],
          ),
          if (controller.image.text.isNotEmpty || controller.imageFileName.value.isNotEmpty)
            TextButton.icon(
              onPressed: () => controller.removeImage(),
              icon: const Icon(Icons.delete_outline),
              label: const Text('Hapus foto'),
            ),
          const SizedBox(height: 8),
          Obx(() {
            final categories = controller.categories;
            final selectedValue = categories.isNotEmpty && categories.any((category) => category.id == controller.categoryId.value)
                ? controller.categoryId.value
                : (categories.isNotEmpty ? categories.first.id : null);

            return DropdownButtonFormField<String>(
              value: selectedValue,
              decoration: const InputDecoration(
                labelText: 'Kategori',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.category_outlined),
              ),
              items: categories.map((category) {
                return DropdownMenuItem<String>(
                  value: category.id,
                  child: Text(category.name),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  controller.categoryId.value = value;
                }
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Pilih kategori';
                }
                return null;
              },
            );
          }),
        ],
      ),
    );
  }
  
  Widget _buildToggleCard() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          SwitchListTile(
            title: const Text('Produk Populer'),
            subtitle: const Text('Tampilkan di bagian populer'),
            value: controller.isPopular.value,
            onChanged: (value) => controller.isPopular.value = value,
          ),
          SwitchListTile(
            title: const Text('Produk Baru'),
            subtitle: const Text('Tampilkan di bagian terbaru'),
            value: controller.isNew.value,
            onChanged: (value) => controller.isNew.value = value,
          ),
        ],
      ),
    );
  }

  Widget _buildImagePreview() {
    if (controller.imageBytes.value != null) {
      return Image.memory(
        controller.imageBytes.value!,
        fit: BoxFit.cover,
      );
    }

    final imageValue = controller.image.text.trim();
    if (imageValue.startsWith('data:image')) {
      try {
        final encoded = imageValue.split(',').last;
        final bytes = base64Decode(encoded);
        return Image.memory(bytes, fit: BoxFit.cover);
      } catch (_) {
        return const Center(child: Icon(Icons.broken_image_outlined, size: 42));
      }
    }

    if (imageValue.isNotEmpty) {
      return Image.network(
        imageValue,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => const Center(child: Icon(Icons.broken_image_outlined, size: 42)),
      );
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.image_outlined, size: 42, color: AppColors.secondary),
          const SizedBox(height: 8),
          Text('Pilih foto produk', style: AppTextStyle.small.copyWith(color: AppColors.grey)),
        ],
      ),
    );
  }
}
