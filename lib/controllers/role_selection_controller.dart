import 'package:get/get.dart';
import 'auth_controller.dart';
import 'api_controller.dart';
import '../constants/api_constants.dart';
import '../view/profile_setup_screen.dart';

class RoleSelectionController extends GetxController {
  // 0 = Donate Blood
  // 1 = Request Blood
  // 2 = Both (Recommended)

  RxInt selectedRole = 2.obs;
  final AuthController authController = Get.find<AuthController>();
  final ApiController apiController = ApiController();

  RxBool isSaving = false.obs;
  void selectRole(int role) {
    selectedRole.value = role;
  }

  Future<void> continueNext() async {
    if (isSaving.value == true) {
      return;
    }

    String preference = 'both';

    if (selectedRole.value == 0) {
      preference = 'donor';
    } else if (selectedRole.value == 1) {
      preference = 'requester';
    }

    Map<String, dynamic> body = {
      'preference': preference,
    };

    isSaving.value = true;

    try {
      final response = await apiController.patch(
        ApiConstants.me,
        body,
        authController.accessToken,
      );

      if (response['success'] == true) {
        authController.user['preference'] = preference;

        Get.off(() => ProfileSetupScreen());
      } else {
        Get.snackbar('Role', 'Role save nahi hua');
      }
    } catch (error) {
      Get.snackbar('Role', error.toString());
    } finally {
      isSaving.value = false;
    }
  }
}
