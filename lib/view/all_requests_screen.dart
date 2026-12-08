import 'package:bloodlink/constants/app_colors.dart';
import 'package:bloodlink/core/responsive.dart';
import 'package:bloodlink/view/blood_request_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/blood_request_feed_controller.dart';

class AllRequestsScreen extends StatelessWidget {
  AllRequestsScreen({super.key});

  final BloodRequestFeedController controller =
  Get.find<BloodRequestFeedController>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Responsive.w(context, 22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: Responsive.h(context, 25)),

                // Header
                Row(
                  children: [
                    SizedBox(
                      width: Responsive.w(context, 48),

                    ),

                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            "All Blood Requests",
                            textAlign: TextAlign.center,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: Responsive.h(context, 5)),

                          Text(
                            "Help someone in need",
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(width: Responsive.w(context, 48)),
                  ],
                ),

                SizedBox(height: Responsive.h(context, 30)),

                // Filter Buttons
                Row(
                  children: [
                    Expanded(
                      child: filterButton(
                        context: context,
                        title: "All",
                        isSelected: true,
                      ),
                    ),

                    SizedBox(width: Responsive.w(context, 10)),

                    Expanded(
                      child: filterButton(
                        context: context,
                        title: "Emergency",
                        isSelected: false,
                      ),
                    ),

                    SizedBox(width: Responsive.w(context, 10)),

                    Expanded(
                      child: filterButton(
                        context: context,
                        title: "Nearby",
                        isSelected: false,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: Responsive.h(context, 30)),

                // Recent Requests Heading
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Recent Requests",
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    Icon(
                      Icons.sort,
                      color: theme.colorScheme.onSurface,
                      size: Responsive.sp(context, 22),
                    ),

                    SizedBox(width: Responsive.w(context, 6)),

                    Text(
                      "Latest first",
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: Responsive.h(context, 22)),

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
                    return Center(
                      child: Column(
                        children: [
                          const Text('No active requests found'),
                          TextButton(
                            onPressed: () {
                              controller.loadRequests();
                            },
                            child: const Text('Refresh'),
                          ),
                        ],
                      ),
                    );
                  }

                  return Column(
                    children: [
                      for (final request in controller.requests)
                        Padding(
                          padding: EdgeInsets.only(
                            bottom: Responsive.h(context, 16),
                          ),
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () {
                              Get.to(
                                    () => BloodRequestDetailsScreen(
                                  requestId: request.id,
                                ),
                              );
                            },
                            child: requestCard(
                              context: context,
                              bloodGroup: request.bloodGroup,
                              name: 'Requester',
                              hospital: '${request.hospital}, ${request.city}',
                              units: '${request.units} '
                                  '${request.units == 1 ? 'Unit' : 'Units'}',
                              distance: 'Distance unavailable',
                              time: MaterialLocalizations.of(context).formatShortDate(
                                request.createdAt.toLocal(),
                              ),
                              isEmergency: request.isEmergency,
                            ),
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

  // Reusable Filter Button
  Widget filterButton({
    required BuildContext context,
    required String title,
    required bool isSelected,
  }) {
    final theme = Theme.of(context);

    return Container(
      height: Responsive.h(context, 44),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(Responsive.w(context, 30)),
        border: Border.all(
          color: isSelected ? AppColors.primary : theme.dividerColor,
          width: 1.5,
        ),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          title,
          style: theme.textTheme.labelLarge?.copyWith(
            color: isSelected ? Colors.white : theme.colorScheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  // Reusable Blood Request Card
  Widget requestCard({
    required BuildContext context,
    required String bloodGroup,
    required String name,
    required String hospital,
    required String units,
    required String distance,
    required String time,
    required bool isEmergency,
  }) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(Responsive.w(context, 16)),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(Responsive.w(context, 14)),
        border: Border.all(color: theme.dividerColor, width: 1.2),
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
                size: Responsive.sp(context, 30),
              ),

              SizedBox(width: Responsive.w(context, 10)),

              Expanded(
                child: Text(
                  "$bloodGroup Blood Needed",
                  maxLines: 2,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              SizedBox(width: Responsive.w(context, 6)),

              // Emergency Badge
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: Responsive.w(context, 10),
                  vertical: Responsive.h(context, 6),
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(Responsive.w(context, 9)),
                ),
                child: Text(
                  isEmergency ? 'Emergency' : 'Normal',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: Responsive.h(context, 16)),

          // Requester Name and Time
          Row(
            children: [
              Icon(
                Icons.person_outline,
                color: theme.colorScheme.onSurface,
                size: Responsive.sp(context, 24),
              ),

              SizedBox(width: Responsive.w(context, 14)),

              Expanded(child: Text(name, style: theme.textTheme.bodyMedium)),

              Text(
                time,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),

          SizedBox(height: Responsive.h(context, 12)),

          // Hospital Information
          informationRow(
            context: context,
            icon: Icons.local_hospital_outlined,
            text: hospital,
          ),

          SizedBox(height: Responsive.h(context, 12)),

          // Units and Distance
          informationRow(
            context: context,
            icon: Icons.location_on_outlined,
            text: "$units · $distance",
          ),

          SizedBox(height: Responsive.h(context, 16)),

          Divider(color: theme.dividerColor, height: 1),

          SizedBox(height: Responsive.h(context, 12)),

          // View Request UI
          Row(
            children: [
              Expanded(
                child: Text(
                  "View Request",
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              Icon(
                Icons.arrow_forward,
                color: AppColors.primary,
                size: Responsive.sp(context, 24),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Reusable Information Row
  Widget informationRow({
    required BuildContext context,
    required IconData icon,
    required String text,
  }) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Icon(
          icon,
          color: theme.colorScheme.onSurface,
          size: Responsive.sp(context, 24),
        ),

        SizedBox(width: Responsive.w(context, 14)),

        Expanded(
          child: Text(
            text,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
        ),
      ],
    );
  }
}
