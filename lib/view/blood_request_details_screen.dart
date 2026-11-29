import 'package:bloodlink/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bloodlink/core/responsive.dart';

class BloodRequestDetailsScreen extends StatelessWidget {
  const BloodRequestDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        title: Text("Blood Request"),
        titleTextStyle: theme.textTheme.titleLarge,
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Responsive.w(context, 22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: Responsive.h(context, 20)),

                Container(
                  width: double.infinity,
                  height: Responsive.h(context, 80),
                  padding: EdgeInsets.symmetric(
                    horizontal: Responsive.w(context, 16),
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(
                      Responsive.w(context, 12),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.water_drop_outlined,
                        size: Responsive.sp(context, 34),
                        color: AppColors.primary,
                      ),

                      SizedBox(width: Responsive.w(context, 16)),

                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "O- Blood Needed",
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: Responsive.h(context, 4)),

                            Text(
                              "Emergency · 2 Units",
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: Responsive.h(context, 24)),

                // Requested By Section
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Requester Avatar
                    CircleAvatar(
                      radius: Responsive.w(context, 26),
                      backgroundImage: const AssetImage(
                        "assets/chat/avatar-usman.png",
                      ),
                    ),

                    SizedBox(width: Responsive.w(context, 16)),

                    // Requester Information
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Requested by",
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: Responsive.h(context, 4)),

                        Text(
                          "Usman Ahmed",
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: Responsive.h(context, 30)),

                // Hospital Information
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.local_hospital_outlined,
                      size: Responsive.sp(context, 26),
                      color: theme.colorScheme.onSurfaceVariant,
                    ),

                    SizedBox(width: Responsive.w(context, 16)),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Hospital",
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),

                          SizedBox(height: Responsive.h(context, 4)),

                          Text(
                            "Mayo Hospital, Lahore",
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: Responsive.h(context, 16)),

                Divider(color: theme.dividerColor),

                SizedBox(height: Responsive.h(context, 16)),

                // Distance Information
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: Responsive.sp(context, 26),
                      color: theme.colorScheme.onSurfaceVariant,
                    ),

                    SizedBox(width: Responsive.w(context, 16)),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Distance from You",
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),

                          SizedBox(height: Responsive.h(context, 4)),

                          Text(
                            "2.4 km",
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: Responsive.h(context, 16)),

                Divider(color: theme.dividerColor),

                SizedBox(height: Responsive.h(context, 16)),

                // Need Before Information
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.access_time_outlined,
                      size: Responsive.sp(context, 26),
                      color: theme.colorScheme.onSurfaceVariant,
                    ),

                    SizedBox(width: Responsive.w(context, 16)),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Need Before",
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),

                          SizedBox(height: Responsive.h(context, 4)),

                          Text(
                            "Today, 10:00 PM",
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: Responsive.h(context, 16)),

                Divider(color: theme.dividerColor),

                SizedBox(height: Responsive.h(context, 16)),

                // Units Required Information
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.water_drop_outlined,
                      size: Responsive.sp(context, 26),
                      color: theme.colorScheme.onSurfaceVariant,
                    ),

                    SizedBox(width: Responsive.w(context, 16)),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Units Required",
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),

                          SizedBox(height: Responsive.h(context, 4)),

                          Text(
                            "2 Units",
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: Responsive.h(context, 24)),
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: ColoredBox(
        color: theme.scaffoldBackgroundColor,
        child: SafeArea(
          top: false,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Responsive.w(context, 22),
              vertical: Responsive.h(context, 12),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Chat with Seeker Button
                SizedBox(
                  width: double.infinity,
                  height: Responsive.h(context, 52),
                  child: OutlinedButton(
                    onPressed: () {
                      // Chat navigation baad mein
                    },
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: AppColors.primary, width: 1.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          Responsive.w(context, 12),
                        ),
                      ),
                    ),
                    child: Text(
                      "Chat with Seeker",
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: Responsive.h(context, 12)),

                // Offer to Donate Button
                SizedBox(
                  width: double.infinity,
                  height: Responsive.h(context, 52),
                  child: ElevatedButton(
                    onPressed: () {
                      // Donation logic baad mein
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          Responsive.w(context, 12),
                        ),
                      ),
                    ),
                    child: Text(
                      "Offer to Donate",
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
