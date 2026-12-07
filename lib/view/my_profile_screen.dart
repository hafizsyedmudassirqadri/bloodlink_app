
import 'package:bloodlink/constants/app_colors.dart';
import 'package:bloodlink/core/responsive.dart';
import 'package:bloodlink/view/saved_donors_screen.dart';
import 'package:bloodlink/view/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/my_profile_controller.dart';
import 'profile_setup_screen.dart';
import '../controllers/home_controller.dart';

class MyProfileScreen extends StatelessWidget {
  MyProfileScreen({super.key});

  final MyProfileController controller = Get.put(MyProfileController());
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      // AppBar
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "My Profile",
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(
            Icons.arrow_back,
            color: theme.colorScheme.onSurface,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Responsive.w(context, 24),
            ),
            child: Column(
              children: [
                SizedBox(height: Responsive.h(context, 12)),

                // Profile Avatar
                Obx(() {
                  final imageBytes =
                      controller.authController.profileImageBytes.value;

                  return CircleAvatar(
                    radius: Responsive.w(context, 48),
                    backgroundColor: theme.colorScheme.surfaceContainerHighest,
                    backgroundImage:
                    imageBytes != null ? MemoryImage(imageBytes) : null,
                    child: imageBytes == null
                        ? Icon(
                      Icons.person,
                      size: Responsive.sp(context, 55),
                      color: theme.colorScheme.onSurfaceVariant,
                    )
                        : null,
                  );
                }),

                SizedBox(height: Responsive.h(context, 12)),

                // Profile Name
                GetBuilder<MyProfileController>(
                  builder: (controller) {
                    return Text(
                      controller.userName,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onSurface,
                      ),
                    );
                  },
                ),

                SizedBox(height: Responsive.h(context, 4)),

                // Blood Group and Role
                Text(
                  '${controller.bloodGroup} · ${controller.role}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),

                SizedBox(height: Responsive.h(context, 20)),

                // Statistics
                Row(
                  children: [
                    Expanded(
                      child: statCard(
                        context: context,
                        value: controller.donations,
                        label: "Donations",
                      ),
                    ),

                    SizedBox(width: Responsive.w(context, 8)),

                    Expanded(
                      child: statCard(
                        context: context,
                        value: controller.requests,
                        label: "Requests",
                      ),
                    ),




                  ],
                ),

                SizedBox(height: Responsive.h(context, 26)),
                Obx(() {
                  return SwitchListTile(
                    title: const Text('Available to donate'),
                    value: controller.isAvailable.value,
                    onChanged: controller.isSaving.value
                        ? null
                        : controller.updateAvailability,
                  );
                }),


                // Edit Profile
                profileMenuTile(
                  context: context,
                  icon: Icons.person_outline,
                  title: "Edit Profile",
                  onTap: () async {
                    final result = await Get.to(
                          () => ProfileSetupScreen(isEditing: true),
                    );

                    if (result == true) {
                      controller.update();
                      Get.find<HomeController>().userName.value = controller.userName;
                    }
                  },
                ),

                SizedBox(height: Responsive.h(context, 5)),

                // Saved Donors
                profileMenuTile(
                  context: context,
                  icon: Icons.favorite_border,
                  title: "Saved Donors",
                  onTap: () {
                    Get.to(() => SavedDonorsScreen());
                  },
                ),

                SizedBox(height: Responsive.h(context, 5)),

                // Donation Cycle
                profileMenuTile(
                  context: context,
                  icon: Icons.access_time_outlined,
                  title: "Donation Cycle",
                  onTap: () {
                    // Navigation later
                  },
                ),

                SizedBox(height: Responsive.h(context, 5)),

                // Settings
                profileMenuTile(
                  context: context,
                  icon: Icons.settings_outlined,
                  title: "Settings",
                  onTap: () {
                    Get.to(() => const SettingsScreen());
                  },
                ),

                SizedBox(height: Responsive.h(context, 5)),

                // Privacy & Security
                profileMenuTile(
                  context: context,
                  icon: Icons.verified_user_outlined,
                  title: "Privacy & Security",
                  onTap: () {
                    // Navigation later
                  },
                ),

                SizedBox(height: Responsive.h(context, 5)),

                // Help & Support
                profileMenuTile(
                  context: context,
                  icon: Icons.chat_bubble_outline,
                  title: "Help & Support",
                  onTap: () {
                    // Navigation later
                  },
                ),

                SizedBox(height: Responsive.h(context, 5)),

                // Logout
                profileMenuTile(
                  context: context,
                  icon: Icons.logout,
                  title: "Logout",
                  isLogout: true,
                  onTap: () {
                    debugPrint('Logout tap hua');
                    controller.authController.logout();
                  },
                ),

                SizedBox(height: Responsive.h(context, 24)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Reusable Statistics Card
  Widget statCard({
    required BuildContext context,
    required String value,
    required String label,
  }) {
    final theme = Theme.of(context);

    return Container(
      height: Responsive.h(context, 66),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(
          Responsive.w(context, 12),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: theme.textTheme.titleLarge?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: Responsive.h(context, 4)),

          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Reusable Profile Menu Tile
  Widget profileMenuTile({
    required BuildContext context,
    required IconData icon,
    required String title,
    VoidCallback? onTap,
    bool isLogout = false,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final iconColor = isLogout
        ? AppColors.primary
        : theme.colorScheme.onSurface;

    return Container(
      width: double.infinity,
      height: Responsive.h(context, 44),
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.w(context, 12),
      ),
      decoration: BoxDecoration(
        color: isDark
            ? theme.colorScheme.surface
            : const Color(0xFFF7F9FC),
        borderRadius: BorderRadius.circular(
          Responsive.w(context, 8),
        ),
        border: Border.all(
          color: isDark
              ? theme.dividerColor
              : const Color(0xFFD5DCE7),
          width: 1,
        ),
      ),

      child: Row(
        children: [
          // Only IconButton handles navigation
          IconButton(
            onPressed: onTap,
            padding: EdgeInsets.zero,
            constraints: BoxConstraints(
              minWidth: Responsive.w(context, 24),
              minHeight: Responsive.h(context, 24),
            ),
            icon: Icon(
              icon,
              size: Responsive.sp(context, 20),
              color: iconColor,
            ),
          ),

          SizedBox(width: Responsive.w(context, 16)),

          // Menu Title
          Expanded(
            child: Text(
              title,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: isLogout
                    ? AppColors.primary
                    : theme.colorScheme.onSurface,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          // Right Arrow
          Icon(
            Icons.chevron_right,
            size: Responsive.sp(context, 20),
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}
