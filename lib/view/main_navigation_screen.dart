import 'package:bloodlink/controllers/navigation_controller.dart';
import 'package:bloodlink/view/all_requests_screen.dart';
import 'package:bloodlink/view/find_donors_screen.dart';
import 'package:bloodlink/view/my_profile_screen.dart';
import 'package:bloodlink/widgets/bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import '../controllers/saved_donors_controller.dart';

import 'package:get/get.dart';

import 'home_screen.dart';
import '../controllers/blood_request_feed_controller.dart';


class MainNavigationScreen extends StatelessWidget {
  MainNavigationScreen({super.key});

  final NavigationController controller = Get.put(NavigationController());
  final SavedDonorsController savedDonorsController =
  Get.put(SavedDonorsController());
  final BloodRequestFeedController feedController =
  Get.put(BloodRequestFeedController());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Temporary screens for testing
    final List<Widget> pages = [
      // Center(
      //   child: Text(
      //     'Home Screen',
      //     style: theme.textTheme.headlineMedium,
      //   ),
      // ),
      HomeScreen(),
      // Center(
      //   child: Text(
      //     'Find Donors Screen',
      //     style: theme.textTheme.headlineMedium,
      //   ),
      // ),
      FindDonorsScreen(),
      // Center(
      //   child: Text('Requests Screen', style: theme.textTheme.headlineMedium),
      // ),

  AllRequestsScreen(),


       MyProfileScreen(),
    ];

    return Obx(
      () => Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,

        // Selected screen
        body: pages[controller.currentIndex.value],
            // controller.currentIndex.value == 1 &&
            //     controller.selectedDonor.value != null
            // ? DonorDetailsScreen(donor: controller.selectedDonor.value!)
            // : pages[controller.currentIndex.value],

        // Bottom navigation
        bottomNavigationBar: BloodLinkBottomNavigationBar(
          currentIndex: controller.currentIndex.value,

          onTap: controller.changeTab,
        ),
      ),
    );
  }
}
