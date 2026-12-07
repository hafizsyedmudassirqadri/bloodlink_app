
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'api_controller.dart';
import 'auth_controller.dart';
import '../constants/api_constants.dart';

class FindDonorsController extends GetxController {

  final ApiController apiController = ApiController();

  final AuthController authController = Get.find<AuthController>();


  final RxList<Map<String, dynamic>> apiDonors =
      <Map<String, dynamic>>[].obs;

  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;
  int currentPage = 1;

  RxInt totalPages = 1.obs;
  RxInt totalDonors = 0.obs;

  // Search TextField Controller
  final TextEditingController searchController =
      TextEditingController();

  // Search Text
  final RxString searchText = ''.obs;

  // Blood Group Filter
  final RxString selectedBloodGroup = 'All'.obs;

  // Distance Filter
  final RxBool nearbyOnly = false.obs;

  // Availability Filter
  final RxBool availableOnly = false.obs;

  // Favorite Donors (For Future Functionality)
  final RxList<String> favorites = <String>[].obs;

  Future<void> loadDonors({int page = 1}) async {
    if (isLoading.value == true) {
      return;
    }
    isLoading.value = true;
    errorMessage.value = '';

    try {
      debugPrint('loadDonors start hua');
      Map<String, String> query = {};

      if (selectedBloodGroup.value != 'All') {
        query['bloodGroup'] = selectedBloodGroup.value;
      }
      if (availableOnly.value == true) {
        query['available'] = 'true';
      }

      String search = searchController.text.trim();

      if (search.isNotEmpty) {
        query['search'] = search;
      }
      final response = await apiController.get(
        ApiConstants.donors,
        authController.accessToken,
        queryParameters: query,
      );
      debugPrint('Donors success: ${response['success']}');
      debugPrint('Donors data: ${response['data']}');
      if (response['success'] == true) {
        List<Map<String, dynamic>> data =
        List<Map<String, dynamic>>.from(response['data']);

        apiDonors.assignAll(data);
        Map<String, dynamic> pagination = response['pagination'];

        currentPage = pagination['page'];
        totalPages.value = pagination['totalPages'];
        totalDonors.value = pagination['total'];
      } else {
        errorMessage.value = 'Do not loaded Donors';
      }
    } catch (error) {
      debugPrint('Donors error: $error');
      errorMessage.value = error.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> nextPage() async {
    if (isLoading.value == true) {
      return;
    }

    if (currentPage >= totalPages.value) {
      return;
    }

    await loadDonors(page: currentPage + 1);
  }


  Future<void> previousPage() async {
    if (isLoading.value == true) {
      return;
    }

    if (currentPage <= 1) {
      return;
    }

    await loadDonors(page: currentPage - 1);
  }

  void resetFilters() {
    if (isLoading.value == true) {
      return;
    }

    searchController.clear();
    searchText.value = '';
    selectedBloodGroup.value = 'All';
    nearbyOnly.value = false;
    availableOnly.value = false;

    loadDonors();
  }




  // Sample Donors Data
  final List<Map<String, String>> donors = [
    {
      'name': 'Hassan Raza',
      'group': 'A+',
      'km': '2.4',
      'city': 'Karachi',
      'status': 'Available',
      'image': 'assets/find donor/avatar-hassan.png',
      'portrait': 'assets/donor details/portrait-hassan.png',
      'donations': '12',
      'verified': 'true',
    },
    {
      'name': 'Ayesha Malik',
      'group': 'O+',
      'km': '3.1',
      'city': 'Karachi',
      'status': 'Available',
      'image': 'assets/find donor/avatar-ayesha.png',
      'portrait': 'assets/donor details/portrait-ayesha.png',
      'donations': '—',
      'verified': 'unknown',
    },
    {
      'name': 'Usman Ali',
      'group': 'B+',
      'km': '4.2',
      'city': 'Karachi',
      'status': 'Busy',
      'image': 'assets/find donor/avatar-usman.png',
      'portrait': 'assets/donor details/portrait-usman.png',
      'donations': '—',
      'verified': 'unknown',
    },
    {
      'name': 'Usman Ahmed',
      'group': 'B-',
      'km': '3.0',
      'city': 'Lahore',
      'status': 'Busy',
      'image': 'assets/find donor/avatar-usman.png',
      'portrait': 'assets/donor details/portrait-usman.png',
      'donations': '3',
      'verified': 'true',
    },
  ];

  // Filtered Donors List
  List<Map<String, String>> get visibleDonors {

    return donors.where((donor) {

      final search =
          searchText.value.toLowerCase().trim();

      // Search by Name, Blood Group, City
      final matchesSearch =
          donor['name']!.toLowerCase().contains(search) ||
          donor['group']!.toLowerCase().contains(search) ||
          donor['city']!.toLowerCase().contains(search);

      // Blood Group Filter
      final matchesGroup =
          selectedBloodGroup.value == 'All' ||
          donor['group'] == selectedBloodGroup.value;

      // Distance Filter
      final matchesDistance =
          !nearbyOnly.value ||
          double.parse(donor['km']!) <= 3.0;

      // Availability Filter
      final matchesAvailability =
          !availableOnly.value ||
          donor['status'] == 'Available';

      return matchesSearch &&
          matchesGroup &&
          matchesDistance &&
          matchesAvailability;

    }).toList();
  }




  // Toggle Distance Filter
  void toggleDistance() {
    nearbyOnly.value = !nearbyOnly.value;
  }

  // Toggle Availability Filter
  void toggleAvailability() {
    if (isLoading.value == true) {
      return;
    }

    availableOnly.value = !availableOnly.value;
    loadDonors();
  }

  // Favorite Functionality (For Future)
  void toggleFavorite(String name) {
    if (favorites.contains(name)) {
      favorites.remove(name);
    } else {
      favorites.add(name);
    }
  }



  @override
  void onInit() {
    super.onInit();
    loadDonors();
  }

  // Dispose Controller
  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
