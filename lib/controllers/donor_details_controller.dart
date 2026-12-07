import 'package:get/get.dart';

import 'api_controller.dart';
import 'auth_controller.dart';
import '../constants/api_constants.dart';

class DonorDetailsController extends GetxController {
  final String donorId;

  DonorDetailsController({required this.donorId});
  final ApiController apiController = ApiController();

  final RxMap<String, dynamic> donorDetails =
      <String, dynamic>{}.obs;

  RxBool isLoading = false.obs;

  RxString errorMessage = ''.obs;



  final AuthController authController = Get.find<AuthController>();
  Future<void> loadDonorDetails(String donorId) async {
    if (isLoading.value == true) {
      return;
    }

    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await apiController.get(
        ApiConstants.donorDetails(donorId),
        authController.accessToken,
      );
      if (response['success'] == true) {
        Map<String, dynamic> data = response['data'];

        donorDetails.assignAll(data);
      } else {
        errorMessage.value = 'Donor details load nahi hui';
      }
    } catch (error) {
      errorMessage.value = error.toString();
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    loadDonorDetails(donorId);
  }

  void sendDonationRequest(String name) {
    Get.snackbar(
      'Coming Soon',
      'Donation request for $name will be added later.',
    );
  }

  void openChat(String name) {
    Get.snackbar('Chat', 'Chat with $name will be added later.');
  }

  void viewLocation() {
    Get.snackbar('Location', 'Map integration will be added later.');
  }
}
