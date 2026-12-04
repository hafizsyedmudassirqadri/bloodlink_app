import 'package:bloodlink/controllers/navigation_controller.dart';
import 'package:bloodlink/view/settings_screen.dart';
import 'package:get/get.dart';
import 'auth_controller.dart';
import 'api_controller.dart';
import '../constants/api_constants.dart';

class HomeController extends GetxController {
  final AuthController authController = Get.find<AuthController>();

  final ApiController apiController = ApiController();

  String get userName {
    if (authController.user['name'] == null) {
      return 'User';
    }

    return authController.user['name'].toString();
  }
  RxString donations = '—'.obs;
  RxString requests = '—'.obs;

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
