import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MasterAdminHomeView extends GetView {
  const MasterAdminHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Master Admin"),
      ),
      body: const Center(
        child: Text(
          "MASTER ADMIN HOMEPAGE",
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}