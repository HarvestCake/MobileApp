import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:harvest/app/modules/admin/widgets/category_dialog.dart';

import '../category/controllers/category_controller.dart';

class CategoryPage extends GetView<CategoryController> {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      return Scaffold(
        floatingActionButton: FloatingActionButton(
          backgroundColor: const Color(0xFF6D4C41),
          child: const Icon(Icons.add),
          onPressed: () {
            Get.dialog(const CategoryDialog());
          },
        ),
        body: controller.categories.isEmpty
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.category_outlined, size: 64, color: Color(0xFF6D4C41)),
                      SizedBox(height: 12),
                      Text('Belum ada kategori', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                      SizedBox(height: 8),
                      Text('Tambahkan kategori pertama Anda dengan tombol + di bawah.'),
                    ],
                  ),
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: controller.categories.length,
                itemBuilder: (context, index) {
                  final item = controller.categories[index];

                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.06),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      leading: Container(
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8F1EA),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: item.icon.isEmpty
                            ? const Icon(Icons.category, color: Color(0xFF6D4C41))
                            : ClipRRect(
                                borderRadius: BorderRadius.circular(14),
                                child: _buildIcon(item.icon),
                              ),
                      ),
                      title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: const Text('Tap edit untuk mengubah atau hapus untuk menghapus'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit_outlined, color: Color(0xFF6D4C41)),
                            onPressed: () {
                              Get.dialog(CategoryDialog(category: item));
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                            onPressed: () {
                              controller.deleteCategory(item.id);
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      );
    });
  }

  Widget _buildIcon(String imageValue) {
    if (imageValue.startsWith('data:image')) {
      try {
        final encoded = imageValue.split(',').last;
        final bytes = base64Decode(encoded);
        return Image.memory(bytes, fit: BoxFit.cover);
      } catch (_) {
        return const Icon(Icons.broken_image_outlined, color: Color(0xFF6D4C41));
      }
    }

    return Image.network(
      imageValue,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => const Icon(Icons.broken_image_outlined, color: Color(0xFF6D4C41)),
    );
  }
}