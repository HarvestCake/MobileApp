import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../theme/app_colors.dart';
import '../../../theme/app_text_style.dart';
import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F8F8),

      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.white,
        title: Text(
          "My Profile",
          style: AppTextStyle.title,
        ),
      ),

      body: Obx(
        () => SingleChildScrollView(
          child: Column(
            children: [

              const SizedBox(height: 30),

              /// Avatar
              Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(.12),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.primary,
                    width: 3,
                  ),
                ),
                child: const Icon(
                  Icons.person,
                  size: 60,
                  color: AppColors.primary,
                ),
              ),

              const SizedBox(height: 18),

              /// Name
              Text(
                controller.userName.value,
                style: AppTextStyle.title.copyWith(
                  fontSize: 22,
                ),
              ),

              const SizedBox(height: 8),

              /// Email
              Text(
                controller.email.value,
                style: AppTextStyle.body.copyWith(
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 30),

              Container(
                margin:
                    const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 25,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(.10),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                                        _buildMenuTile(
                      icon: Icons.person_outline,
                      title: "Edit Profile",
                      onTap: () {},
                    ),

                    _buildMenuTile(
                      icon: Icons.location_on_outlined,
                      title: "Shipping Address",
                      onTap: () {},
                    ),

                    _buildMenuTile(
                      icon: Icons.shopping_bag_outlined,
                      title: "My Orders",
                      onTap: () {},
                    ),

                    _buildMenuTile(
                      icon: Icons.favorite_border,
                      title: "My Favorites",
                      onTap: () {},
                    ),

                    _buildMenuTile(
                      icon: Icons.notifications_none,
                      title: "Notifications",
                      onTap: () {},
                    ),

                    _buildMenuTile(
                      icon: Icons.lock_outline,
                      title: "Change Password",
                      onTap: () {},
                    ),

                    _buildMenuTile(
                      icon: Icons.help_outline,
                      title: "Help Center",
                      onTap: () {},
                    ),

                    _buildMenuTile(
                      icon: Icons.privacy_tip_outlined,
                      title: "Privacy Policy",
                      onTap: () {},
                    ),

                    _buildMenuTile(
                      icon: Icons.star_border,
                      title: "Rate App",
                      onTap: () {},
                    ),

                    const Divider(height: 30),

                    _buildMenuTile(
                      icon: Icons.logout,
                      title: "Logout",
                      color: Colors.red,
                      onTap: controller.logout,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              Text(
                "Harvest Bakery",
                style: AppTextStyle.body,
              ),

              const SizedBox(height: 4),

              Text(
                "Version 1.0.0",
                style: AppTextStyle.body.copyWith(
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color color = Colors.black87,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 15,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: color == Colors.red
                  ? Colors.red
                  : AppColors.primary,
            ),

            const SizedBox(width: 18),

            Expanded(
              child: Text(
                title,
                style: AppTextStyle.body.copyWith(
                  color: color,
                ),
              ),
            ),

            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}