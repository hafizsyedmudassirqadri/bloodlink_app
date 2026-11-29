
import 'package:get/get.dart';
import 'package:bloodlink/models/blood_request_model.dart';

class BloodRequestFeedController extends GetxController {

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
}
