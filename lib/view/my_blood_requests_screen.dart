import 'package:bloodlink/constants/app_colors.dart';
import 'package:bloodlink/core/responsive.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/my_blood_requests_controller.dart';

class MyBloodRequestsScreen extends StatelessWidget {
  MyBloodRequestsScreen({super.key});

  final MyBloodRequestsController controller =
  Get.put(MyBloodRequestsController());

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
                Obx(() {
                  return Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            controller.changeStatus('open');
                          },
                          child: requestTab(
                            context: context,
                            title: 'Open',
                            isSelected: controller.selectedStatus.value == 'open',
                          ),
                        ),
                      ),

                      SizedBox(width: Responsive.w(context, 8)),

                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            controller.changeStatus('fulfilled');
                          },
                          child: requestTab(
                            context: context,
                            title: 'Completed',
                            isSelected:
                            controller.selectedStatus.value == 'fulfilled',
                          ),
                        ),
                      ),

                      SizedBox(width: Responsive.w(context, 8)),

                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            controller.changeStatus('cancelled');
                          },
                          child: requestTab(
                            context: context,
                            title: 'Cancelled',
                            isSelected:
                            controller.selectedStatus.value == 'cancelled',
                          ),
                        ),
                      ),
                    ],
                  );
                }),

                SizedBox(height: Responsive.h(context, 34)),

                Obx(() {
                  if (controller.isLoading.value == true) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (controller.errorMessage.value.isNotEmpty) {
                    return Center(
                      child: Column(
                        children: [
                          Text(
                            controller.errorMessage.value,
                            textAlign: TextAlign.center,
                          ),
                          TextButton(
                            onPressed: () {
                              controller.loadRequests();
                            },
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    );
                  }

                  if (controller.requests.isEmpty) {
                    return const Center(
                      child: Text('No requests found'),
                    );
                  }

                  return Column(
                    children: [
                      for (final request in controller.requests)
                        Padding(
                          padding: EdgeInsets.only(
                            bottom: Responsive.h(context, 20),
                          ),
                          child: requestCard(
                            context: context,
                            bloodGroup: request.bloodGroup,
                            units: '${request.units} '
                                '${request.units == 1 ? 'Unit' : 'Units'}',
                            hospital: request.hospital,
                            status: request.status,
                            isCompleted: request.status == 'fulfilled',
                          ),
                        ),
                    ],
                  );
                }),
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
