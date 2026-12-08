import 'package:bloodlink/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bloodlink/core/responsive.dart';
import '../controllers/blood_request_details_controller.dart';

class BloodRequestDetailsScreen extends StatelessWidget {
  final String requestId;
  late final BloodRequestDetailsController controller;

  BloodRequestDetailsScreen({
    super.key,
    required this.requestId,
  }) {
    controller = Get.put(
      BloodRequestDetailsController(requestId: requestId),
      tag: requestId,
    );
  }

  @override
  Widget build(BuildContext context) {
final theme = Theme.of(context);

return Obx(() {
if (controller.isLoading.value == true) {
return Scaffold(
appBar: AppBar(
title: const Text('Blood Request'),
),
body: const Center(
child: CircularProgressIndicator(),
),
);
}

if (controller.errorMessage.value.isNotEmpty) {
return Scaffold(
appBar: AppBar(
title: const Text('Blood Request'),
),
body: Center(
child: Padding(
padding: const EdgeInsets.all(22),
child: Column(
mainAxisSize: MainAxisSize.min,
children: [
Text(
controller.errorMessage.value,
textAlign: TextAlign.center,
),
TextButton(
onPressed: controller.loadRequestDetails,
child: const Text('Retry'),
),
],
),
),
),
);
}

if (controller.requestDetails.isEmpty) {
  return Scaffold(
    appBar: AppBar(
      title: const Text('Blood Request'),
    ),
    body: const Center(
      child: Text('Request details not available'),
    ),
  );
}

// Data available hai, ab values nikalo.
  final request = controller.requestDetails;

  final bloodGroup = request['bloodGroup']?.toString() ?? '—';
  final hospital = request['hospital']?.toString() ?? '—';
  final city = request['city']?.toString() ?? '—';
  final units = request['units'];
  final isEmergency = request['isEmergency'] == true;

  String unitsText = '—';

  if (units != null) {
    unitsText = '$units ${units == 1 ? 'Unit' : 'Units'}';
  }

  final requestType = isEmergency ? 'Emergency' : 'Normal';

  String deadlineText = 'Not available';

  final deadline = DateTime.tryParse(
    request['needBefore']?.toString() ?? '',
  );

  if (deadline != null) {
    final localDate = deadline.toLocal();

    final dateText =
    MaterialLocalizations.of(context).formatMediumDate(localDate);

    final timeText = TimeOfDay.fromDateTime(localDate).format(context);

    deadlineText = '$dateText · $timeText';
  }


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
                        '$bloodGroup Blood Needed',
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: Responsive.h(context, 4)),

                            Text(
                              '$requestType · $unitsText',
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
                      backgroundColor: theme.colorScheme.surfaceContainerHighest,
                      child: Icon(
                        Icons.person,
                        color: theme.colorScheme.onSurfaceVariant,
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
                          'Name not available',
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
                            hospital,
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
                            'City',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),

                          SizedBox(height: Responsive.h(context, 4)),

                          Text(
                            city,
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
                            deadlineText,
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
                            unitsText,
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
                Obx(() {
                  if (controller.isResponseLoading.value == true) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (controller.responseError.value.isNotEmpty) {
                    return Column(
                      children: [
                        Text(
                          controller.responseError.value,
                          textAlign: TextAlign.center,
                        ),
                        TextButton(
                          onPressed: controller.loadMyResponse,
                          child: const Text('Retry offer status'),
                        ),
                      ],
                    );
                  }

                  final hasResponse = controller.myResponse.isNotEmpty;

                  String buttonText = 'Offer to Donate';

                  if (hasResponse) {
                    final status = controller.myResponse['status'];

                    if (status == 'pending') {
                      buttonText = 'Offer sent — Pending';
                    } else if (status == 'accepted') {
                      buttonText = 'Offer Accepted';
                    } else if (status == 'donated') {
                      buttonText = 'Donation Confirmed';
                    } else if (status == 'rejected') {
                      buttonText = 'Offer Rejected';
                    } else if (status == 'withdrawn') {
                      buttonText = 'Offer Withdrawn';
                    } else {
                      buttonText = 'Offer Closed';
                    }
                  }

                  final request = controller.requestDetails;

                  final isOwner =
                      request['ownerId'] == controller.authController.user['id'];

                  final isOpen = request['status'] == 'open';

                  final deadline = DateTime.tryParse(
                    request['needBefore']?.toString() ?? '',
                  );

                  bool deadlineValid = false;

                  if (deadline != null) {
                    deadlineValid = deadline.isAfter(DateTime.now());
                  }

                  if (isOwner) {
                    buttonText = 'Your Request';
                  } else if (!hasResponse) {
                    if (!isOpen) {
                      buttonText = 'Request Closed';
                    } else if (deadline == null) {
                      buttonText = 'Deadline unavailable';
                    } else if (!deadlineValid) {
                      buttonText = 'Request Expired';
                    }
                  }

                  final canOffer =
                      controller.hasLoadedResponse.value &&
                          !hasResponse &&
                          !controller.isResponding.value &&
                          !isOwner &&
                          isOpen &&
                          deadlineValid;

                  return SizedBox(
                    width: double.infinity,
                    height: Responsive.h(context, 52),
                    child: ElevatedButton(
                      onPressed: canOffer ? controller.offerToDonate : null,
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
                      child: controller.isResponding.value
                          ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                          : Text(
                        buttonText,
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
});
  }
}
