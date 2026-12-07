
import 'package:bloodlink/constants/app_colors.dart';
import 'package:bloodlink/core/responsive.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/saved_donors_controller.dart';

class SavedDonorsScreen extends StatelessWidget {
  SavedDonorsScreen({super.key});

  final SavedDonorsController controller =
  Get.find<SavedDonorsController>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Saved Donors",
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.onSurface,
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
child: Obx(() {
if (controller.isLoading.value == true) {
return const Center(
child: CircularProgressIndicator(),
);
}

if (controller.errorMessage.value.isNotEmpty) {
  return Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          controller.errorMessage.value,
          textAlign: TextAlign.center,
        ),
        TextButton(
          onPressed: controller.loadSavedDonors,
          child: const Text('Retry'),
        ),
      ],
    ),
  );
}

if (controller.savedDonors.isEmpty) {
  return const Center(
    child: Text('No saved donors yet'),
  );
}
return ListView.separated(
  padding: EdgeInsets.symmetric(
    horizontal: Responsive.w(context, 22),
  ),
  itemCount: controller.savedDonors.length,
  separatorBuilder: (context, index) {
    return Divider(color: theme.dividerColor, height: 1);
  },
  itemBuilder: (context, index) {
    final record = controller.savedDonors[index];
    Map<String, dynamic> donor = record['donor'];

    return savedDonorCard(
      context: context,
      donorId: record['donorId'],
      name: donor['name'] ?? 'Donor',
      bloodGroup: donor['bloodGroup'] ?? '—',
      city: donor['city'] ?? '—',
      status: donor['available'] == true
          ? 'Available'
          : 'Unavailable',
      image: donor['avatarUrl'],
    );
  },
);
}),
      ),
    );
  }

  // Reusable Saved Donor Card
  Widget savedDonorCard({
    required BuildContext context,
    required String donorId,
    required String name,
    required String bloodGroup,
    required String city,
    required String status,
    String? image,
  }) {
    final theme = Theme.of(context);

    final isAvailable = status == "Available";

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: Responsive.h(context, 22),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Donor Avatar
          CircleAvatar(
            radius: Responsive.w(context, 25),
            backgroundColor: theme.colorScheme.surfaceContainerHighest,
            child: ClipOval(
              child: image == null
                  ? const Icon(Icons.person)
                  : Image.network(
                image,
                width: Responsive.w(context, 50),
                height: Responsive.w(context, 50),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.person);
                },
              ),
            ),
          ),

          SizedBox(width: Responsive.w(context, 14)),

          // Donor Information
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onSurface,
                  ),
                ),

                SizedBox(height: Responsive.h(context, 4)),

                // Blood Group and Distance
                Text(
                  "$bloodGroup · $city",
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),

                SizedBox(height: Responsive.h(context, 4)),

                // Availability
                Text(
                  status,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: isAvailable
                        ? AppColors.success
                        : Colors.orange,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(width: Responsive.w(context, 10)),

          // Saved Heart Icon
          Obx(() {
            return IconButton(
              tooltip: 'Remove saved donor',
              onPressed: controller.isSaving.value
                  ? null
                  : () {
                controller.removeDonor(donorId);
              },
              icon: Icon(
                Icons.favorite,
                color: AppColors.primary,
                size: Responsive.sp(context, 26),
              ),
            );
          }),
        ],
      ),
    );
  }
}
