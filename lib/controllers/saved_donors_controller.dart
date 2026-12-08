import 'package:get/get.dart';
import 'api_controller.dart';
import 'auth_controller.dart';
import '../constants/api_constants.dart';

class SavedDonorsController extends GetxController {
  final ApiController apiController = ApiController();

  final AuthController authController = Get.find<AuthController>();

  final RxList<Map<String, dynamic>> savedDonors =
      <Map<String, dynamic>>[].obs;

  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;
  RxBool isSaving = false.obs;

  Future<void> loadSavedDonors() async {
    if (isLoading.value == true) {
      return;
    }

    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await apiController.get(
        ApiConstants.savedDonors,
        authController.accessToken,
      );
      if (response['success'] == true) {
        List<Map<String, dynamic>> data =
        List<Map<String, dynamic>>.from(response['data']);

        savedDonors.assignAll(data);
      } else {
        errorMessage.value = 'Saved donors load nahi hue';
      }
    } catch (error) {
      errorMessage.value = error.toString();
    } finally {
      isLoading.value = false;
    }
  }



  Future<void> saveDonor(String donorId) async {
    if (isSaving.value == true) {
      return;
    }

    Map<String, dynamic> body = {
      'donorId': donorId,
    };
    isSaving.value = true;

    try {
      final response = await apiController.post(
        ApiConstants.savedDonors,
        body,
        accessToken: authController.accessToken,
      );
      if (response['success'] == true) {
        Get.snackbar('Saved Donors', 'Donor saved successfully');

        await loadSavedDonors();
      } else {
        Get.snackbar('Saved Donors', 'Donor save nahi hua');
      }
    } catch (error) {
      Get.snackbar('Saved Donors', error.toString());
    } finally {
      isSaving.value = false;
    }
  }

  Future<void> removeDonor(String donorId) async {
    if (isSaving.value == true) {
      return;
    }

    isSaving.value = true;

    try {
      await apiController.delete(
        ApiConstants.removeSavedDonor(donorId),
        authController.accessToken,
      );

      await loadSavedDonors();
    } catch (error) {
      Get.snackbar('Saved Donors', error.toString());
    } finally {
      isSaving.value = false;
    }
  }

  bool isDonorSaved(String donorId) {
    for (final record in savedDonors) {
      if (record['donorId'] == donorId) {
        return true;
      }
    }

    return false;
  }

  @override
  void onInit() {
    super.onInit();
    loadSavedDonors();
  }
}