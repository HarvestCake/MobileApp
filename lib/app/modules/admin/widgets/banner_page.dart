import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../banner/controllers/banner_controller.dart';
import 'banner_dialog.dart';

class BannerPage extends GetView<BannerController> {
  const BannerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Obx(() {
        final canAdd = controller.banners.length < 5;
        return FloatingActionButton.extended(
          backgroundColor: const Color(0xFF6D4C41),
          onPressed: canAdd ? () => Get.dialog(const BannerDialog()) : null,
          icon: const Icon(Icons.add),
          label: const Text('Tambah Banner'),
        );
      }),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.banners.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.image_outlined, size: 64, color: Color(0xFF6D4C41)),
                  SizedBox(height: 12),
                  Text('Belum ada banner', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  SizedBox(height: 8),
                  Text('Tambah banner pertama Anda dengan tombol di bawah.'),
                ],
              ),
            ),
          );
        }

        return GridView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.banners.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.78,
          ),
          itemBuilder: (context, index) {
            final banner = controller.banners[index];
            final imageUrl = controller.imageUrl(banner.image);

            return Card(
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              elevation: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        if (imageUrl.startsWith('data:image'))
                          Image.memory(
                            Uri.parse(imageUrl).data!.contentAsBytes(),
                            fit: BoxFit.cover,
                          )
                        else if (imageUrl.startsWith('http'))
                          Image.network(imageUrl, fit: BoxFit.cover)
                        else if (File(imageUrl).existsSync())
                          Image.file(File(imageUrl), fit: BoxFit.cover)
                        else
                          Container(
                            color: Colors.grey.shade200,
                            alignment: Alignment.center,
                            child: const Icon(Icons.broken_image_outlined, size: 40),
                          ),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: CircleAvatar(
                            radius: 16,
                            backgroundColor: Colors.white,
                            child: IconButton(
                              padding: EdgeInsets.zero,
                              icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 18),
                              onPressed: () {
                                Get.defaultDialog(
                                  title: 'Hapus Banner',
                                  middleText: 'Yakin ingin menghapus banner ini?',
                                  textConfirm: 'Ya',
                                  textCancel: 'Batal',
                                  onConfirm: () {
                                    Get.back();
                                    controller.deleteBanner(banner.id);
                                  },
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(banner.title, style: const TextStyle(fontWeight: FontWeight.w700), maxLines: 1, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 4),
                        Text(banner.subtitle, style: TextStyle(color: Colors.grey.shade600, fontSize: 12), maxLines: 2, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 8),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            onPressed: () => Get.dialog(BannerDialog(banner: banner)),
                            icon: const Icon(Icons.edit_outlined, size: 18),
                            label: const Text('Edit'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}