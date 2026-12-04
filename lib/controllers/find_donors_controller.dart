
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FindDonorsController extends GetxController {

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
    availableOnly.value = !availableOnly.value;
  }

  // Favorite Functionality (For Future)
  void toggleFavorite(String name) {
    if (favorites.contains(name)) {
      favorites.remove(name);
    } else {
      favorites.add(name);
    }
  }

  // Reset Filters
  void resetFilters() {
    searchController.clear();

    searchText.value = '';
    selectedBloodGroup.value = 'All';
    nearbyOnly.value = false;
    availableOnly.value = false;
  }

  // Dispose Controller
  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
