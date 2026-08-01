import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/address_controller.dart';
import '../../../data/models/address_model.dart';

class AddressFormView extends StatelessWidget {
  final AddressModel? address;

  const AddressFormView({
    super.key,
    this.address,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AddressController>();

    final recipientController = TextEditingController(text: address?.recipientName ?? "");
    final phoneController = TextEditingController(text: address?.phone ?? "");
    final addressController = TextEditingController(text: address?.detailAddress ?? "");
    final cityController = TextEditingController(text: address?.city ?? "");
    final provinceController = TextEditingController(text: address?.province ?? "");
    final districtController = TextEditingController(text: address?.district ?? "");
    final postalCodeController = TextEditingController(text: address?.postalCode ?? "");
    final isDefault = RxBool(address?.isDefault ?? false);

    return Scaffold(
      appBar: AppBar(
        title: Text(address == null ? "Tambah Alamat" : "Edit Alamat"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildTextField("Nama Penerima", recipientController),
            const SizedBox(height: 12),
            _buildTextField("No. Telepon", phoneController, keyboardType: TextInputType.phone),
            const SizedBox(height: 12),
            _buildTextField("Alamat Lengkap", addressController, maxLines: 3),
            const SizedBox(height: 12),
            _buildTextField("Kota", cityController),
            const SizedBox(height: 12),
            _buildTextField("Provinsi", provinceController),
            const SizedBox(height: 12),
            _buildTextField("Kecamatan / District", districtController),
            const SizedBox(height: 12),
            _buildTextField("Kode Pos", postalCodeController, keyboardType: TextInputType.number),
            const SizedBox(height: 16),
            Obx(
              () => SwitchListTile(
                value: isDefault.value,
                title: const Text("Jadikan alamat utama"),
                onChanged: (value) => isDefault.value = value,
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () async {
                  final user = controller.auth.currentUser;
                  if (user == null) {
                    Get.snackbar("Error", "User tidak ditemukan");
                    return;
                  }

                  if (recipientController.text.isEmpty ||
                      phoneController.text.isEmpty ||
                      addressController.text.isEmpty ||
                      cityController.text.isEmpty ||
                      provinceController.text.isEmpty ||
                      districtController.text.isEmpty ||
                      postalCodeController.text.isEmpty) {
                    Get.snackbar("Error", "Semua field harus diisi");
                    return;
                  }

                  final model = AddressModel(
                    id: address?.id ?? "",
                    userId: user.id,
                    recipientName: recipientController.text.trim(),
                    phone: phoneController.text.trim(),
                    detailAddress: addressController.text.trim(),
                    city: cityController.text.trim(),
                    province: provinceController.text.trim(),
                    district: districtController.text.trim(),
                    postalCode: postalCodeController.text.trim(),
                    isDefault: isDefault.value,
                  );

                  if (address == null) {
                    await controller.service.addAddress(model);
                  } else {
                    await controller.service.updateAddress(address!.id, model);
                  }

                  await controller.loadAddress();
                  Get.back();
                },
                child: const Text("Simpan Alamat"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    );
  }
}
