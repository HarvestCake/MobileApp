import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:harvest/app/data/models/address_model.dart';
import 'package:harvest/app/data/services/address_service.dart';
import 'package:harvest/app/data/services/auth_service.dart';



class AddressController extends GetxController {

  final service = AddressService();
  final auth = AuthService();

  final addresses = <AddressModel>[].obs;

  final loading = false.obs;

  @override
  void onInit() {
    loadAddress();
    super.onInit();
  }

  Future<void> loadAddress() async {

    loading.value = true;

    try {

      final user = auth.currentUser;

      if(user!=null){

        addresses.value =
            await service.getAddress(user.id);

      }

    } finally {

      loading.value = false;

    }

  }

  Future<void> delete(String id) async{

    await service.deleteAddress(id);

    loadAddress();

  }

}