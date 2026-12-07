
import 'package:bloodlink/view/chat_screen.dart';
import 'package:bloodlink/view/request_tracking_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../constants/app_colors.dart';
import '../core/responsive.dart';
import '../controllers/donor_details_controller.dart';


class DonorDetailsScreen extends StatelessWidget {
  final String donorId;
  final DonorDetailsController controller;

  DonorDetailsScreen({
    super.key,
    required this.donorId,
  }) : controller = Get.put(
    DonorDetailsController(donorId: donorId),
    tag: donorId,
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
return Obx(() {
  if (controller.isLoading.value == true) {
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Donor Details'),
      ),
      body: const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
  if (controller.errorMessage.value.isNotEmpty) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Donor Details'),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              controller.errorMessage.value,
              textAlign: TextAlign.center,
            ),
            TextButton(
              onPressed: () {
                controller.loadDonorDetails(donorId);
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
final donor = controller.donorDetails;
  final name = donor['name']?.toString() ?? 'Donor';
  final group = donor['bloodGroup']?.toString() ?? '—';
  final city = donor['city']?.toString() ?? '—';
  final donations = donor['donationCount']?.toString() ?? '—';
  final isAvailable = donor['available'] == true;

    return Scaffold(
      // Background follows Light / Dark / System theme
      backgroundColor: theme.scaffoldBackgroundColor,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Responsive.w(context, 18),
              vertical: Responsive.h(context, 12),
            ),

            child: Column(
              children: [
                // 1. DONOR PORTRAIT
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(
                        Responsive.w(context, 14),
                      ),

                      child: Container(
                        width: double.infinity,
                        height: Responsive.h(context, 205),
                        color: theme.colorScheme.surfaceContainerHighest,
                        child: donor['avatarUrl'] == null
                            ? const Icon(Icons.person, size: 80)
                            : Image.network(
                          donor['avatarUrl'],
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.person, size: 80);
                          },
                        ),
                      ),
                    ),

                    // Back button
                    Positioned(
                      top: Responsive.h(context, 8),
                      left: Responsive.w(context, 8),

                      child: IconButton(
                        onPressed: () {
                          Get.back();
                        },

                        style: IconButton.styleFrom(
                          backgroundColor: Colors.black45,
                        ),

                        icon: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: Responsive.h(context, 18)),

                // 2. DONOR NAME
                Text(
                  name,
                  textAlign: TextAlign.center,

                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontSize: Responsive.sp(context, 25),
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: Responsive.h(context, 5)),

                // 3. VERIFIED DONOR



                SizedBox(height: Responsive.h(context, 12)),

                // 4. AVAILABILITY
                Container(
                  width: Responsive.w(context, 130),

                  padding: EdgeInsets.symmetric(
                    vertical: Responsive.h(context, 7),
                  ),

                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,

                    borderRadius: BorderRadius.circular(
                      Responsive.w(context, 25),
                    ),

                    border: Border.all(
                      color: theme.dividerColor,
                    ),
                  ),

                  child: Text(
                    isAvailable ? 'Available' : 'Unavailable',
                    textAlign: TextAlign.center,

                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: isAvailable
                          ? AppColors.success
                          : Colors.orange,
                    ),
                  ),
                ),

                SizedBox(height: Responsive.h(context, 20)),

                // 5. DONOR INFORMATION CARDS
                Row(
                  children: [
                    infoCard(
                      context,
                      group,
                      'Blood Group',
                      isDark,
                    ),

                    SizedBox(width: Responsive.w(context, 7)),

                    infoCard(
                      context,
                      city,
                      'City',
                      isDark,
                    ),

                    SizedBox(width: Responsive.w(context, 7)),

                    infoCard(
                      context,
                      donations,
                      'Donations',
                      isDark,
                    ),
                  ],
                ),

                SizedBox(height: Responsive.h(context, 40)),

                // 6. SEND DONATION REQUEST
                SizedBox(
                  width: double.infinity,
                  height: Responsive.h(context, 45),

                  child: ElevatedButton(
                    onPressed: () {
                      controller.sendDonationRequest(name);
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          Responsive.w(context, 10),
                        ),
                      ),
                    ),

                    child: Text(
                      'Send Donation Request',

                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: Responsive.h(context, 12)),

                // 7. CHAT AND LOCATION BUTTONS
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: Responsive.h(context, 43),

                        child: OutlinedButton(
                          onPressed: () {
                            controller.openChat(name);
                          },

                          style: OutlinedButton.styleFrom(
                            foregroundColor:
                                theme.colorScheme.onSurface,

                            side: BorderSide(
                              color: theme.colorScheme.onSurface,
                            ),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                Responsive.w(context, 10),
                              ),
                            ),
                          ),

                          child: Text(
                            'Chat',

                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(width: Responsive.w(context, 5)),

                    Expanded(
                      child: SizedBox(
                        height: Responsive.h(context, 43),

                        child: OutlinedButton(
                          onPressed: () {
                            controller.viewLocation();
                          },

                          style: OutlinedButton.styleFrom(
                            foregroundColor:
                                theme.colorScheme.onSurface,

                            side: BorderSide(
                              color: theme.colorScheme.onSurface,
                            ),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                Responsive.w(context, 10),
                              ),
                            ),
                          ),

                          child: Text(
                            'View Location',
                            maxLines: 1,

                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontSize: Responsive.sp(context, 13),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: Responsive.h(context, 15)),
              ],
            ),
          ),
        ),
      ),
    );
});
  }

  // REUSABLE INFORMATION CARD
  Widget infoCard(
    BuildContext context,
    String value,
    String label,
    bool isDark,
  ) {
    final theme = Theme.of(context);

    return Expanded(
      child: Container(
        height: Responsive.h(context, 66),

        decoration: BoxDecoration(
          color: isDark
              ? const Color(0xFF47252E)
              : const Color(0xFFFFE8EC),

          borderRadius: BorderRadius.circular(
            Responsive.w(context, 12),
          ),
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              value,

              style: theme.textTheme.headlineMedium?.copyWith(
                fontSize: Responsive.sp(context, 21),
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),

            SizedBox(height: Responsive.h(context, 3)),

            Text(
              label,

              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: Responsive.sp(context, 11),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
