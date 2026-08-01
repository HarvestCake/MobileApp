import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:harvest/app/modules/admin/order/controllers/order_controller.dart';
import 'package:harvest/app/theme/app_colors.dart';


class OrderPage extends GetView<OrderController> {
  const OrderPage({super.key});

  String _normalizeStatus(String status) {
    final lower = status.toLowerCase();
    if (lower.contains('pesanan dibuat') || lower.contains('pending')) {
      return 'pesanan dibuat';
    }
    if (lower.contains('diproses') || lower.contains('processing')) {
      return 'diproses';
    }
    if (lower.contains('dikirim') || lower.contains('shipping')) {
      return 'dikirim';
    }
    if (lower.contains('selesai') || lower.contains('completed') || lower.contains('delivered')) {
      return 'selesai';
    }
    if (lower.contains('dibatalkan') || lower.contains('cancel') || lower.contains('canceled') || lower.contains('cancelled')) {
      return 'dibatalkan';
    }
    return status;
  }

  Color statusColor(String status) {
    switch (_normalizeStatus(status)) {
      case "pesanan dibuat":
        return Colors.orange;
      case "diproses":
        return Colors.blue;
      case "dikirim":
        return Colors.indigo;
      case "selesai":
        return Colors.green;
      case "dibatalkan":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: Obx(() {

        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (controller.orders.isEmpty) {
          return const Center(
            child: Text("Belum ada order"),
          );
        }

        return RefreshIndicator(

          onRefresh: controller.refreshData,

          child: ListView.builder(

            padding: const EdgeInsets.all(16),

            itemCount: controller.orders.length,

            itemBuilder: (context, index) {

              final order = controller.orders[index];

              return Card(

                margin: const EdgeInsets.only(
                  bottom: 15,
                ),

                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(18),
                ),

                child: Padding(

                  padding: const EdgeInsets.all(16),

                  child: Column(

                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      Text(
                        "Order #${order.id}",
                        style: const TextStyle(
                          fontWeight:
                              FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        "User : ${order.userId}",
                      ),

                      Text(
                        "Total : Rp ${order.totalPrice.toStringAsFixed(0)}",
                      ),

                      Text(
                        "Pembayaran : ${order.paymentMethod}",
                      ),

                      Text(
                        "Alamat : ${order.shippingAddress}",
                      ),

                      Text(
                        "Jumlah Item : ${order.items.length}",
                      ),

                      Text(
                        "Tanggal : ${order.createdAt}",
                      ),

                      const SizedBox(height: 15),

                      Row(

                        children: [

                          Expanded(

                            child: DropdownButtonFormField<String>(

                              initialValue: _normalizeStatus(order.status),

                              decoration:
                                  const InputDecoration(

                                border:
                                    OutlineInputBorder(),

                              ),

                              items: [
                                const DropdownMenuItem(
                                  value: "pesanan dibuat",
                                  child: Text("Pesanan Dibuat"),
                                ),

                                const DropdownMenuItem(
                                  value: "diproses",
                                  child: Text("Diproses"),
                                ),

                                const DropdownMenuItem(
                                  value: "dikirim",
                                  child: Text("Dikirim"),
                                ),

                                const DropdownMenuItem(
                                  value: "selesai",
                                  child: Text("Selesai"),
                                ),

                                const DropdownMenuItem(
                                  value: "dibatalkan",
                                  child: Text("Dibatalkan"),
                                ),
                              ],

                              onChanged: (value) {

                                if (value == null) {
                                  return;
                                }

                                controller.changeStatus(
                                  order.id,
                                  _normalizeStatus(value),
                                );

                              },

                            ),

                          ),

                          const SizedBox(width: 10),

                          Container(

                            padding:
                                const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),

                            decoration: BoxDecoration(

                              color: statusColor(
                                order.status,
                              ),

                              borderRadius:
                                  BorderRadius.circular(
                                50,
                              ),

                            ),

                            child: Text(

                              order.status,

                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight:
                                    FontWeight.bold,
                              ),

                            ),

                          ),

                        ],

                      ),

                      const SizedBox(height: 15),

                      SizedBox(

                        width: double.infinity,

                        child: ElevatedButton.icon(

                          style:
                              ElevatedButton.styleFrom(

                            backgroundColor:
                                Colors.red,

                          ),

                          onPressed: () {

                            Get.defaultDialog(

                              title: "Konfirmasi",

                              middleText:
                                  "Hapus order ini?",

                              textCancel: "Batal",

                              textConfirm: "Hapus",

                              confirmTextColor:
                                  Colors.white,

                              onConfirm: () async {

                                Get.back();

                                await controller
                                    .deleteOrder(
                                  order.id,
                                );

                              },

                            );

                          },

                          icon: const Icon(
                            Icons.delete,
                            color: Colors.white,
                          ),

                          label: const Text(
                            "Hapus Order",
                            style: TextStyle(
                              color: Colors.white,
                            ),
                          ),

                        ),

                      ),

                    ],

                  ),

                ),

              );

            },

          ),

        );

      }),

    );

  }

}