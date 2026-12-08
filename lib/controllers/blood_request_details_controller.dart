import 'package:get/get.dart';

import 'api_controller.dart';
import 'auth_controller.dart';
import '../constants/api_constants.dart';
import '../core/api_exception.dart';

class BloodRequestDetailsController extends GetxController {
  final String requestId;

  BloodRequestDetailsController({
    required this.requestId,
  });

  final ApiController apiController = ApiController();

  final AuthController authController =
  Get.find<AuthController>();

  final RxMap<String, dynamic> requestDetails =
      <String, dynamic>{}.obs;

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  final RxBool isResponding = false.obs;
  final RxMap<String, dynamic> myResponse =
      <String, dynamic>{}.obs;

  final RxBool isResponseLoading = false.obs;
  final RxBool hasLoadedResponse = false.obs;
  final RxString responseError = ''.obs;

  Future<void> loadRequestDetails() async {
    if (isLoading.value == true) {
      return;
    }

    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await apiController.get(
        ApiConstants.requestDetails(requestId),
        authController.accessToken,
      );

      if (response['success'] == true) {
        final data = Map<String, dynamic>.from(
          response['data'],
        );

        requestDetails.assignAll(data);
      } else {
        errorMessage.value = 'Request details load nahi hui.';
      }
    } catch (error) {
      errorMessage.value = error.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> offerToDonate() async {
    if (isResponding.value == true) {
      return;
    }
    if (isLoading.value == true || requestDetails.isEmpty) {
      return;
    }

    if (requestDetails['ownerId'] == authController.user['id']) {
      Get.snackbar(
        'Donation Offer',
        'Apni request par offer nahi bhej sakte.',
      );
      return;
    }

    if (requestDetails['status'] != 'open') {
      Get.snackbar(
        'Donation Offer',
        'Ye request ab open nahi hai.',
      );
      return;
    }

    final deadline = DateTime.tryParse(
      requestDetails['needBefore']?.toString() ?? '',
    );

    if (deadline == null || !deadline.isAfter(DateTime.now())) {
      Get.snackbar(
        'Donation Offer',
        'Request ki deadline guzar gayi hai ya available nahi hai.',
      );
      return;
    }

    if (isResponseLoading.value == true ||
        hasLoadedResponse.value == false) {
      Get.snackbar(
        'Donation Offer',
        'Pehle offer status load hone dein. Error ho to Retry karein.',
      );
      return;
    }

    if (myResponse.isNotEmpty) {
      Get.snackbar(
        'Donation Offer',
        'Is request par aapka response pehle se maujood hai.',
      );
      return;
    }
    isResponding.value = true;

    try {
      final response = await apiController.post(
        ApiConstants.requestResponses(requestId),
        {},
        accessToken: authController.accessToken,
      );

      if (response['success'] == true) {
        Get.snackbar(
          'Donation Offer',
          "The offer has been sent. Please wait for the requester's decision.",
        );

        await loadMyResponse();
        await loadRequestDetails();
      } else {
        Get.snackbar(
          'Donation Offer',
          "The offer was not sent.",
        );
      }
    } on ApiException catch (error) {
      Get.snackbar(
        'Donation Offer',
        error.message,
      );

      if (error.statusCode == 409) {
        await loadMyResponse();
        await loadRequestDetails();
      }
    } catch (error) {
      Get.snackbar(
        'Donation Offer',
        error.toString(),
      );
    } finally {
      isResponding.value = false;
    }
  }

  Future<void> loadMyResponse() async {
    if (isResponseLoading.value == true) {
      return;
    }

    isResponseLoading.value = true;
    hasLoadedResponse.value = false;
    responseError.value = '';

    try {
      final response = await apiController.get(
        ApiConstants.requestResponses(requestId),
        authController.accessToken,
      );

      if (response['success'] == true) {
        Map<String, dynamic> foundResponse = {};

        for (final item in response['data']) {
          if (item['donorId'] == authController.user['id']) {
            foundResponse = Map<String, dynamic>.from(item);
            break;
          }
        }

        myResponse.assignAll(foundResponse);
        hasLoadedResponse.value = true;
      } else {
        responseError.value = 'Offer status load nahi hua.';
      }
    } catch (error) {
      responseError.value = error.toString();
    } finally {
      isResponseLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    loadRequestDetails();
    loadMyResponse();
  }
}