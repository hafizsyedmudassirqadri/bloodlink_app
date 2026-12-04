
import 'package:bloodlink/constants/app_colors.dart';
import 'package:bloodlink/core/responsive.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SavedDonorsScreen extends StatelessWidget {
  const SavedDonorsScreen({super.key});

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
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Responsive.w(context, 22),
            ),
            child: Column(
              children: [
                SizedBox(height: Responsive.h(context, 25)),

                // Hassan Raza
                savedDonorCard(
                  context: context,
                  name: "Hassan Raza",
                  bloodGroup: "A+",
                  distance: "1.2 km",
                  status: "Available",
                  image: "assets/find donor/avatar-hassan.png",
                ),

                Divider(
                  color: theme.dividerColor,
                  height: 1,
                ),

                // Ayesha Malik
                savedDonorCard(
                  context: context,
                  name: "Ayesha Malik",
                  bloodGroup: "O+",
                  distance: "2.6 km",
                  status: "Available",
                  image: "assets/find donor/avatar-ayesha.png",
                ),

                Divider(
                  color: theme.dividerColor,
                  height: 1,
                ),

                // Usman Ali
                savedDonorCard(
                  context: context,
                  name: "Usman Ali",
                  bloodGroup: "B+",
                  distance: "3.1 km",
                  status: "Available",
                  image: "assets/find donor/avatar-usman.png",
                ),

                Divider(
                  color: theme.dividerColor,
                  height: 1,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Reusable Saved Donor Card
  Widget savedDonorCard({
    required BuildContext context,
    required String name,
    required String bloodGroup,
    required String distance,
    required String status,
    required String image,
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
            backgroundColor:
                theme.colorScheme.surfaceContainerHighest,
            backgroundImage: AssetImage(image),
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
                  "$bloodGroup · $distance",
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
          IconButton(
            onPressed: () {
              // Unsave functionality later
            },
            icon: Icon(
              Icons.favorite_border,
              color: AppColors.primary,
              size: Responsive.sp(context, 26),
            ),
          ),
        ],
      ),
    );
  }
}
