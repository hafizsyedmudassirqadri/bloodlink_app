import 'package:get/get.dart';
import 'auth_controller.dart';
import 'api_controller.dart';
import '../constants/api_constants.dart';

class MyProfileController extends GetxController {
  final AuthController authController = Get.find<AuthController>();
  final ApiController apiController = ApiController();

  RxBool isSaving = false.obs;
  RxBool isAvailable = false.obs;

  String get userName {
    if (authController.user['name'] == null) {
      return 'User';
    }

    return authController.user['name'].toString();
  }

  String get bloodGroup {
    if (authController.user['bloodGroup'] == null) {
      return 'Not selected';
    }

    return authController.user['bloodGroup'].toString();
  }

  String get role {
    String preference = authController.user['preference'].toString();
    print('Profile preference: $preference');
    if (preference == 'donor') {
      return 'Donor';
    } else if (preference == 'requester') {
      return 'Requester';
    } else if (preference == 'both') {
      return 'Donor & Requester';
    }

    return 'Not selected';
  }

  String get donations {
    if (authController.user['donationCount'] == null) {
      return '—';
    }

    return authController.user['donationCount'].toString();
  }


  String get requests {
    if (authController.user['requestCount'] == null) {
      return '—';
    }

    return authController.user['requestCount'].toString();
  }


  Future<void> updateAvailability(bool value) async {
    if (isSaving.value == true) {
      return;
    }

    Map<String, dynamic> body = {
      'available': value,
    };

    isSaving.value = true;

    try {
      final response = await apiController.patch(
        ApiConstants.me,
        body,
        authController.accessToken,
      );

      if (response['success'] == true) {
        isAvailable.value = value;
        authController.user['available'] = value;
      } else {
        Get.snackbar('Availability', 'Availability save nahi hui');
      }
    } catch (error) {
      Get.snackbar('Availability', error.toString());
    } finally {
      isSaving.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();

    isAvailable.value = authController.user['available'] == true;
  }
}