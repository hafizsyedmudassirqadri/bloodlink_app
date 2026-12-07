import 'package:get/get.dart';

import 'api_controller.dart';
import 'auth_controller.dart';
import '../constants/api_constants.dart';
import '../models/blood_request_model.dart';

class MyBloodRequestsController extends GetxController {
  final ApiController apiController = ApiController();

  final AuthController authController = Get.find<AuthController>();

  final RxList<BloodRequestModel> requests =
      <BloodRequestModel>[].obs;

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  final RxString selectedStatus = 'open'.obs;

  int currentPage = 1;
  final RxInt totalPages = 0.obs;
  final RxInt totalRequests = 0.obs;

  Future<void> loadRequests({int page = 1}) async {
    if (isLoading.value == true) {
      return;
    }

    isLoading.value = true;
    errorMessage.value = '';

    try {
      Map<String, String> query = {
        'mine': 'true',
        'status': selectedStatus.value,
        'page': page.toString(),
        'limit': '20',
      };

      final response = await apiController.get(
        ApiConstants.requests,
        authController.accessToken,
        queryParameters: query,
      );

      if (response['success'] == true) {
        List<BloodRequestModel> loadedRequests = [];

        for (final item in response['data']) {
          final request = BloodRequestModel.fromJson(item);
          loadedRequests.add(request);
        }

        requests.assignAll(loadedRequests);

        final pagination = response['pagination'];
        currentPage = pagination['page'];
        totalPages.value = pagination['totalPages'];
        totalRequests.value = pagination['total'];
      } else {
        errorMessage.value = 'Requests load nahi hui.';
      }
    } catch (error) {
      errorMessage.value = error.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> changeStatus(String status) async {
    if (isLoading.value == true) {
      return;
    }

    if (selectedStatus.value == status) {
      return;
    }

    selectedStatus.value = status;

    await loadRequests(page: 1);
  }

  @override
  void onInit() {
    super.onInit();
    loadRequests();
  }
}