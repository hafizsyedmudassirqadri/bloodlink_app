import 'package:bloodlink/constants/app_colors.dart';
import 'package:bloodlink/controllers/find_donors_controller.dart';
import 'package:bloodlink/controllers/navigation_controller.dart';
import 'package:bloodlink/core/responsive.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'donor_details_screen.dart';
import '../controllers/saved_donors_controller.dart';

class FindDonorsScreen extends StatelessWidget {
  FindDonorsScreen({super.key});

  final FindDonorsController controller = Get.put(FindDonorsController());
  final SavedDonorsController savedController =
  Get.find<SavedDonorsController>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: Responsive.w(context, 22),
          vertical: Responsive.h(context, 14),
        ),

        child: Column(
          children: [
            // HEADER
            Row(
              children: [
                SizedBox(
                  width: Responsive.w(context, 44),
                  child: IconButton(
                    onPressed: () {
                      Get.find<NavigationController>().changeTab(0);
                    },
                    icon: Icon(
                      Icons.arrow_back,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),

                Expanded(
                  child: Text(
                    'Find Blood Donors',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontSize: Responsive.sp(context, 22),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                SizedBox(width: Responsive.w(context, 44)),
              ],
            ),

            SizedBox(height: Responsive.h(context, 22)),

            // SEARCH BAR
            TextField(
              controller: controller.searchController,

              textInputAction: TextInputAction.search,
              onSubmitted: (value) {
                controller.loadDonors();
              },

              onChanged: (value) {
                controller.searchText.value = value;
              },

              style: theme.textTheme.bodyMedium,

              decoration: InputDecoration(
                hintText: 'Search by blood group, area or name',

                hintStyle: theme.textTheme.bodySmall,

                prefixIcon: Icon(
                  Icons.search,
                  color: theme.colorScheme.onSurface,
                  size: Responsive.sp(context, 22),
                ),

                filled: true,
                fillColor: theme.colorScheme.surface,

                contentPadding: EdgeInsets.symmetric(
                  vertical: Responsive.h(context, 13),
                  horizontal: Responsive.w(context, 12),
                ),

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    Responsive.w(context, 10),
                  ),
                  borderSide: BorderSide(color: theme.dividerColor),
                ),

                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    Responsive.w(context, 10),
                  ),
                  borderSide: BorderSide(
                    color: theme.colorScheme.primary,
                    width: 1.5,
                  ),
                ),
              ),
            ),

            SizedBox(height: Responsive.h(context, 16)),

            // FILTER BUTTONS
            Obx(() {
              return Row(
                children: [
                  // Blood Group Filter
                  Expanded(
                    child: PopupMenuButton<String>(
                      onSelected: (value) {
                        if (controller.isLoading.value == true) {
                          return;
                        }

                        controller.selectedBloodGroup.value = value;
                        controller.loadDonors();
                      },

                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          value: 'All',
                          child: Text('All Groups'),
                        ),
                        const PopupMenuItem(value: 'A+', child: Text('A+')),
                        const PopupMenuItem(value: 'A-', child: Text('A-')),
                        const PopupMenuItem(value: 'B+', child: Text('B+')),
                        const PopupMenuItem(value: 'B-', child: Text('B-')),
                        const PopupMenuItem(value: 'AB+', child: Text('AB+')),
                        const PopupMenuItem(value: 'AB-', child: Text('AB-')),
                        const PopupMenuItem(value: 'O+', child: Text('O+')),
                        const PopupMenuItem(value: 'O-', child: Text('O-')),
                      ],

                      child: filterButton(
                        context,
                        controller.selectedBloodGroup.value == 'All'
                            ? 'Blood Group'
                            : controller.selectedBloodGroup.value,
                        controller.selectedBloodGroup.value != 'All',
                      ),
                    ),
                  ),

                  SizedBox(width: Responsive.w(context, 7)),

                  // Distance Filter
                  Expanded(
                    child: GestureDetector(
                      onTap: controller.toggleDistance,

                      child: filterButton(
                        context,
                        controller.nearbyOnly.value
                            ? 'Within 3 km'
                            : 'Distance',
                        controller.nearbyOnly.value,
                      ),
                    ),
                  ),

                  SizedBox(width: Responsive.w(context, 7)),

                  // Availability Filter
                  Expanded(
                    child: GestureDetector(
                      onTap: controller.toggleAvailability,

                      child: filterButton(
                        context,
                        controller.availableOnly.value
                            ? 'Available'
                            : 'Availability',
                        controller.availableOnly.value,
                      ),
                    ),
                  ),
                ],
              );
            }),

            SizedBox(height: Responsive.h(context, 18)),

            // DONOR COUNT AND RESET FILTER ICON
            Obx(
              () => Row(
                children: [
                  Text(
                    "${controller.totalDonors.value} Donors Found",
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontSize: Responsive.sp(context, 17),
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Spacer(),

                  IconButton(
                    tooltip: 'Reset Filters',
                    onPressed: controller.resetFilters,

                    icon: Image.asset(
                      'assets/find donor/filter.png',
                      width: Responsive.w(context, 24),
                      height: Responsive.w(context, 24),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: Responsive.h(context, 8)),

            // DONORS LIST
            Expanded(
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
                          style: theme.textTheme.bodyMedium,
                        ),
                        TextButton(
                          onPressed: controller.loadDonors,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }
                final donors = controller.apiDonors;

                if (donors.isEmpty) {
                  return Center(
                    child: Text(
                      "No Donors Found",
                      style: theme.textTheme.bodyMedium,
                    ),
                  );
                }

                return ListView.separated(
                  itemCount: donors.length,

                  separatorBuilder: (context, index) {
                    return Divider(
                      color: theme.dividerColor,
                      height: Responsive.h(context, 12),
                    );
                  },

                  itemBuilder: (context, index) {

                    final donor = donors[index];

                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,

                      onTap: () {
                        Get.to(
                              () => DonorDetailsScreen(
                            donorId: donor['id'],
                          ),
                        );
                      },

                      child: donorCard(context, donor),
                    );
                  },
                );
              }),
            ),

            Obx(() {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: controller.isLoading.value ||
                        controller.currentPage <= 1
                        ? null
                        : controller.previousPage,
                    child: const Text('Previous'),
                  ),
                  TextButton(
                    onPressed: controller.isLoading.value ||
                        controller.currentPage >= controller.totalPages.value
                        ? null
                        : controller.nextPage,
                    child: const Text('Next'),
                  ),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }

  // REUSABLE FILTER BUTTON
  Widget filterButton(BuildContext context, String title, bool isSelected) {
    final theme = Theme.of(context);

    final isDark = theme.brightness == Brightness.dark;

    return Container(
      height: Responsive.h(context, 34),
      alignment: Alignment.center,

      decoration: BoxDecoration(
        color: isSelected
            ? (isDark ? const Color(0xFF47252E) : const Color(0xFFFFE8EC))
            : theme.colorScheme.surface,

        borderRadius: BorderRadius.circular(Responsive.w(context, 22)),

        border: Border.all(
          color: isSelected ? AppColors.primary : theme.dividerColor,
        ),
      ),

      child: FittedBox(
        fit: BoxFit.scaleDown,

        child: Text(
          title,
          textAlign: TextAlign.center,

          style: theme.textTheme.bodySmall?.copyWith(
            fontSize: Responsive.sp(context, 12),
            fontWeight: FontWeight.w600,

            color: isSelected ? AppColors.primary : theme.colorScheme.onSurface,
          ),
        ),
      ),
    );
  }

  // REUSABLE DONOR CARD
  Widget donorCard(BuildContext context, Map<String, dynamic> donor) {
    final theme = Theme.of(context);

    final name = donor['name']!;

    final isAvailable = donor['available'] == true;
    String donorInfo = '${donor['bloodGroup']} · ${donor['city']}';

    if (donor['distanceKm'] != null) {
      donorInfo =
      '${donor['bloodGroup']} · ${donor['distanceKm']} km · ${donor['city']}';
    }

    return Container(
      width: double.infinity,

      padding: EdgeInsets.symmetric(
        vertical: Responsive.h(context, 12),
        horizontal: Responsive.w(context, 2),
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [
          // DONOR AVATAR
          CircleAvatar(
            radius: Responsive.w(context, 25),
            backgroundColor: theme.colorScheme.surfaceContainerHighest,
            child: ClipOval(
              child: donor['avatarUrl'] == null
                  ? Icon(
                Icons.person,
                color: theme.colorScheme.onSurfaceVariant,
              )
                  : Image.network(
                donor['avatarUrl'],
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

          // DONOR INFORMATION
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                // Donor Name
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,

                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: Responsive.h(context, 4)),

                // Blood Group, Distance, City
                Text(
                  donorInfo,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,

                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),

                SizedBox(height: Responsive.h(context, 4)),

                // DONOR AVAILABILITY STATUS
                Row(
                  children: [
                    Container(
                      width: Responsive.w(context, 7),
                      height: Responsive.h(context, 7),

                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isAvailable ? AppColors.success : Colors.orange,
                      ),
                    ),

                    SizedBox(width: Responsive.w(context, 5)),

                    Text(
                      isAvailable ? 'Available' : 'Unavailable',

                      style: theme.textTheme.bodySmall?.copyWith(
                        color: isAvailable ? AppColors.success : Colors.orange,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(width: Responsive.w(context, 8)),

          // FAVORITE / SAVE ICON BUTTON
          Obx(() {
            final String donorId = donor['id'];
            final bool isSaved = savedController.isDonorSaved(donorId);

            final bool isBusy =
                savedController.isSaving.value ||
                    savedController.isLoading.value;

            return IconButton(
              tooltip: isSaved ? 'Remove saved donor' : 'Save donor',
              onPressed: isBusy
                  ? null
                  : () {
                if (isSaved) {
                  savedController.removeDonor(donorId);
                } else {
                  savedController.saveDonor(donorId);
                }
              },
              icon: Icon(
                isSaved ? Icons.favorite : Icons.favorite_border,
                color: AppColors.primary,
                size: Responsive.sp(context, 27),
              ),
            );
          }),
        ],
      ),
    );
  }
}
