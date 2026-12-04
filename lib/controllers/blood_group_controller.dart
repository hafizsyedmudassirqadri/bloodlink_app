import 'package:get/get.dart';
import 'api_controller.dart';
import 'auth_controller.dart';
import '../constants/api_constants.dart';
import '../view/main_navigation_screen.dart';
class BloodGroupController extends GetxController {
  final ApiController apiController = ApiController();

  final AuthController authController = Get.find<AuthController>();

  // All blood groups
  final List<String> bloodGroups = [
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-',
  ];

  // Selected blood group
  RxString selectedGroup = ''.obs;

  RxBool isSaving = false.obs;

  void selectGroup(String group) {
    selectedGroup.value = group;
  }

  // Continue button action
  Future<void> continueNext() async {
    if (isSaving.value == true) {
      return;
    }
    String bloodGroup = selectedGroup.value;

    if (bloodGroup.isEmpty) {
      Get.snackbar('Blood Group', 'Plz Select the blood group');
      return;
    }

    Map<String, dynamic> body = {
      'bloodGroup': bloodGroup,
    };
    isSaving.value = true;
    try {
      final response = await apiController.patch(
        ApiConstants.me,
        body,
        authController.accessToken,

      );
      if (response['success'] == true) {
        authController.user['bloodGroup'] = bloodGroup;
        Get.snackbar('Blood Group', 'Blood group saved');

        Get.offAll(() => MainNavigationScreen());
      } else {
        Get.snackbar('Blood Group', 'Do not save Blood group');
      }
    } catch (error) {
      Get.snackbar('Blood Group', error.toString());
    } finally {
      isSaving.value = false;
    }
  }
}
