import 'package:bloodlink/constants/app_colors.dart';
import 'package:bloodlink/core/responsive.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyBloodRequestsScreen extends StatelessWidget {
  const MyBloodRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Responsive.w(context, 24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: Responsive.h(context, 28)),

                // Screen Title

                // Header with Back Arrow
                Row(
                  children: [
                    SizedBox(
                      width: Responsive.w(context, 48),
                      child: IconButton(
                        onPressed: () {
                          Get.back();
                        },
                        icon: Icon(
                          Icons.arrow_back,
                          color: theme.colorScheme.onSurface,
                          size: Responsive.sp(context, 26),
                        ),
                      ),
                    ),

                    Expanded(
                      child: Text(
                        "My Blood Requests",
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                    ),

                    // Title ko center mein rakhne ke liye
                    SizedBox(width: Responsive.w(context, 48)),
                  ],
                ),

                SizedBox(height: Responsive.h(context, 38)),

                // Active and Completed Tabs
                Row(
                  children: [
                    Expanded(
                      child: requestTab(
                        context: context,
                        title: "Active (1)",
                        isSelected: true,
                      ),
                    ),

                    SizedBox(width: Responsive.w(context, 10)),

                    Expanded(
                      child: requestTab(
                        context: context,
                        title: "Completed (2)",
                        isSelected: false,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: Responsive.h(context, 34)),

                // Active Blood Request Card
                requestCard(
                  context: context,
                  bloodGroup: "O-",
                  units: "2 Units",
                  hospital: "Mayo Hospital",
                  status: "In Progress",
                  isCompleted: false,
                ),

                SizedBox(height: Responsive.h(context, 28)),

                // Completed Blood Request Card
                requestCard(
                  context: context,
                  bloodGroup: "A+",
                  units: "1 Unit",
                  hospital: "Services Hospital",
                  status: "Completed · 12 Nov 2026",
                  isCompleted: true,
                ),

                SizedBox(height: Responsive.h(context, 24)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Reusable Active / Completed Tab
  Widget requestTab({
    required BuildContext context,
    required String title,
    required bool isSelected,
  }) {
    final theme = Theme.of(context);

    return Container(
      height: Responsive.h(context, 36),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(Responsive.w(context, 25)),
        border: Border.all(
          color: isSelected ? AppColors.primary : theme.dividerColor,
          width: 1,
        ),
      ),
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: theme.textTheme.labelMedium?.copyWith(
          color: isSelected ? Colors.white : theme.colorScheme.onSurface,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // Reusable Blood Request Card
  Widget requestCard({
    required BuildContext context,
    required String bloodGroup,
    required String units,
    required String hospital,
    required String status,
    required bool isCompleted,
  }) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.w(context, 16),
        vertical: Responsive.h(context, 20),
      ),
      decoration: BoxDecoration(
        color: theme.brightness == Brightness.light
            ? const Color(0xFFF7F9FC)
            : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(Responsive.w(context, 12)),
        border: Border.all(
          color: theme.brightness == Brightness.light
              ? const Color(0xFFD5DCE7)
              : theme.dividerColor,
          width: 1,
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Blood Group Heading
          Row(
            children: [
              Icon(
                Icons.water_drop_outlined,
                color: AppColors.primary,
                size: Responsive.sp(context, 26),
              ),

              SizedBox(width: Responsive.w(context, 12)),

              Expanded(
                child: Text(
                  "$bloodGroup Blood Request",
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: Responsive.h(context, 20)),

          // Units, Hospital and Chat Icon
          Row(
            children: [
              Expanded(
                child: Text(
                  "$units · $hospital",
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ),

              SizedBox(width: Responsive.w(context, 10)),

              Icon(
                Icons.chat_outlined,
                color: AppColors.primary,
                size: Responsive.sp(context, 22),
              ),
            ],
          ),

          SizedBox(height: Responsive.h(context, 20)),

          // Request Status
          Text(
            status,
            style: theme.textTheme.bodySmall?.copyWith(
              color: isCompleted ? const Color(0xFF00B884) : AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
