import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:harvest/app/modules/admin/profile/controllers/profile_controller.dart';
import 'package:harvest/app/theme/app_colors.dart';

class ProfilePage extends GetView<ProfileController> {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Profile"),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        final user = controller.user.value;

        if (user == null) {
          return const Center(
            child: Text("Data profile tidak ditemukan"),
          );
        }

        return RefreshIndicator(
          onRefresh: controller.refreshProfile,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const SizedBox(height: 10),

              Center(
                child: CircleAvatar(
                  radius: 55,
                  backgroundColor: AppColors.primary.withOpacity(.15),
                  child: const Icon(
                    Icons.person,
                    size: 60,
                    color: AppColors.primary,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Center(
                child: Text(
                  user.name,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 6),

              Center(
                child: Text(
                  user.email,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 15,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Card(
                elevation: 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: [
                    _tile(
                      Icons.person_outline,
                      "Nama",
                      user.name,
                    ),
                    const Divider(height: 1),
                    _tile(
                      Icons.email_outlined,
                      "Email",
                      user.email,
                    ),
                    // const Divider(height: 1),
                    // _tile(
                    //   Icons.phone_outlined,
                    //   "Nomor HP",
                    //   user.phone.isEmpty
                    //       ? "-"
                    //       : user.phone,
                    // ),
                    const Divider(height: 1),
                    _tile(
                      Icons.admin_panel_settings_outlined,
                      "Role",
                      user.role.toUpperCase(),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.refresh),
                  label: const Text("Refresh"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: controller.refreshProfile,
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.logout),
                  label: const Text("Logout"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: controller.logout,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _tile(
    IconData icon,
    String title,
    String value,
  ) {
    return ListTile(
      leading: Icon(
        icon,
        color: AppColors.primary,
      ),
      title: Text(title),
      subtitle: Text(value),
    );
  }
}