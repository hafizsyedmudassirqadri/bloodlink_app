import 'package:bloodlink/controllers/navigation_controller.dart';
import 'package:bloodlink/view/settings_screen.dart';
import 'package:get/get.dart';
import 'auth_controller.dart';
import 'api_controller.dart';
import '../constants/api_constants.dart';
import 'package:flutter/foundation.dart';

class HomeController extends GetxController {
  final AuthController authController = Get.find<AuthController>();

  final ApiController apiController = ApiController();

  RxString userName = 'User'.obs;
  RxString donations = '—'.obs;
  RxString requests = '—'.obs;

  Future<void> loadProfile() async {
    try {
      debugPrint('loadProfile start hua');
      final response = await apiController.get(
        ApiConstants.me,
        authController.accessToken,
      );
      if (response['success'] == true) {
        Map<String, dynamic> data = response['data'];
        authController.user = data;

        if (data['name'] != null) {
          userName.value = data['name'].toString();
        }

        donations.value = data['donationCount'].toString();
        requests.value = data['requestCount'].toString();
        debugPrint('Profile success: ${response['success']}');
        debugPrint('Profile data: ${response['data']}');
      } else {
        Get.snackbar('Profile', 'Do not load Profile');
      }
    } catch (error) {
      Get.snackbar('Profile', error.toString());
    }
  }

  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  // Open another bottom navigation tab
  void changeTab(int index) {
    Get.find<NavigationController>().changeTab(index);
  }

   // Open settings screen
  void openSettings() {
    Get.to(() => const SettingsScreen());
  }

  // Temporary notification action
  void openNotifications() {
    Get.snackbar('Notifications', 'Notifications screen will be added later.');
  }

  // Temporary action for future screens
  void comingSoon(String title) {
    Get.snackbar(title, 'This feature will be added later.');
  }
}
