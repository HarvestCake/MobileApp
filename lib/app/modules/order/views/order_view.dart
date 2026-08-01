import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:harvest/app/modules/main_navigation/controllers/main_navigation_controller.dart';
import 'package:harvest/app/routes/app_pages.dart';

import '../../../theme/app_colors.dart';
import '../../../theme/app_text_style.dart';
import '../../../data/models/order_model.dart';
import '../controllers/order_controller.dart';

class OrderView extends GetView<UserOrderController> {
  const OrderView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Get.offAllNamed(
                Routes.MAIN_NAVIGATION,
                arguments: 0
            );
            }
        ),
        title: const Text('Pesanan Saya'),
        centerTitle: true,
      ),
      body: Obx(
        () {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.orders.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.receipt_long_outlined,
                    size: 90,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 16),
                  Text('Belum ada pesanan', style: AppTextStyle.title),
                  const SizedBox(height: 8),
                  Text(
                    'Semua pesanan kamu akan muncul di sini.',
                    textAlign: TextAlign.center,
                    style: AppTextStyle.body.copyWith(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: controller.refreshOrder,
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: controller.orders.length,
              separatorBuilder: (_, _) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final OrderModel order = controller.orders[index];
                return _buildOrderCard(order);
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildOrderCard(OrderModel order) {
    final steps = _statusSteps(order.status);
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Status: ${order.status}',
                  style: AppTextStyle.body.copyWith(
                    color: _statusColor(order.status),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              'Tanggal: ${order.createdAt.toLocal().toString().split(' ').first}',
              style: AppTextStyle.body.copyWith(color: Colors.grey[600]),
            ),
            const SizedBox(height: 16),
            _buildProcessStepper(steps),
            const SizedBox(height: 16),
            Text('Rincian Pesanan', style: AppTextStyle.title.copyWith(fontSize: 16)),
            const SizedBox(height: 10),
            _buildInfoRow('Total Harga', 'Rp ${order.total.toStringAsFixed(0)}'),
            const SizedBox(height: 6),
            _buildInfoRow('Jumlah Item', '${order.items.length}'),
            const SizedBox(height: 6),
            _buildInfoRow('Metode Pembayaran', order.paymentMethod),
            const SizedBox(height: 6),
            _buildInfoRow('Alamat Pengiriman', order.shippingAddress.isNotEmpty ? order.shippingAddress : 'Tidak tersedia'),
            const SizedBox(height: 6),
            _buildInfoRow('Tanggal Pesanan', order.createdAt.toLocal().toString().split(' ').first),
            const SizedBox(height: 16),
            if (order.items.isNotEmpty) ...[
              Text('Item Terdaftar', style: AppTextStyle.title.copyWith(fontSize: 16)),
              const SizedBox(height: 10),
              ...order.items.map(_buildItemRow),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildProcessStepper(List<String> steps) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: steps.map((step) {
        final isActive = step.startsWith('active:');
        final title = isActive ? step.replaceFirst('active:', '') : step;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isActive ? AppColors.primary : Colors.grey.shade300,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                title,
                style: AppTextStyle.body.copyWith(
                  color: isActive ? Colors.black : Colors.grey[600],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child: Text(label, style: AppTextStyle.body.copyWith(color: Colors.grey[700])),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 5,
          child: Text(value, style: AppTextStyle.body.copyWith(fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }

  Widget _buildItemRow(dynamic item) {
    final name = item["name"]?.toString() ?? item["product_name"]?.toString() ?? item["title"]?.toString() ?? 'Item';
    final qty = item["quantity"]?.toString() ?? item["qty"]?.toString() ?? '1';
    final price = item["price"]?.toString() ?? item["subtotal"]?.toString() ?? '';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              name,
              style: AppTextStyle.body.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          Text('x$qty', style: AppTextStyle.body.copyWith(color: Colors.grey[600])),
          const SizedBox(width: 12),
          if (price.isNotEmpty)
            Text('Rp $price', style: AppTextStyle.body.copyWith(color: AppColors.primary)),
        ],
      ),
    );
  }

  List<String> _statusSteps(String status) {
  final lower = status.toLowerCase();

  int activeIndex = 0;

  if (lower == "pending" ||
      lower.contains("pesanan dibuat")) {
    activeIndex = 0;
  } else if (lower == "processing" ||
      lower.contains("diproses")) {
    activeIndex = 1;
  } else if (lower == "shipping" ||
      lower.contains("dikirim")) {
    activeIndex = 2;
  } else if (lower == "completed" ||
      lower.contains("selesai")) {
    activeIndex = 3;
  }

  const steps = [
    "Pesanan dibuat",
    "Diproses",
    "Dikirim",
    "Selesai",
  ];

  return List.generate(
    steps.length,
    (index) =>
        index <= activeIndex
            ? "active:${steps[index]}"
            : "inactive:${steps[index]}",
  );
}

  Color _statusColor(String status) {
    final lower = status.toLowerCase();
    if (lower.contains('selesai') || lower.contains('delivered')) {
      return Colors.green;
    }
    if (lower.contains('dikirim') || lower.contains('shipping')) {
      return Colors.orange;
    }
    if (lower.contains('diproses') || lower.contains('processing')) {
      return Colors.blue;
    }
    return Colors.grey;
  }
}

extension on String {
  toLocal() {}
}
