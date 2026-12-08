
import 'package:get/get.dart';
import 'package:bloodlink/models/blood_request_model.dart';
import 'api_controller.dart';
import 'auth_controller.dart';
import '../constants/api_constants.dart';

class BloodRequestFeedController extends GetxController {
  final ApiController apiController = ApiController();

  final AuthController authController = Get.find<AuthController>();

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  int currentPage = 1;
  final RxInt totalPages = 0.obs;
  final RxInt totalRequests = 0.obs;
  // All Blood Requests
  final RxList<BloodRequestModel> requests =
      <BloodRequestModel>[].obs;

  // Add New Request
  void addRequest(BloodRequestModel request) {
    requests.insert(0, request);
  }

  // Get Latest Request
  BloodRequestModel? get latestRequest {
    if (requests.isEmpty) {
      return null;
    }

    return requests.first;
  }
  Future<void> loadRequests({int page = 1}) async {
    if (isLoading.value == true) {
      return;
    }

    isLoading.value = true;
    errorMessage.value = '';

    try {
      Map<String, String> query = {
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

        final pagination = response['pagination'];

        currentPage = pagination['page'];
        totalPages.value = pagination['totalPages'];
        totalRequests.value = pagination['total'];

        requests.assignAll(loadedRequests);
      } else {
        errorMessage.value = 'Requests load nahi hui.';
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
    loadRequests();
  }
}
