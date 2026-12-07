// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// import 'dart:convert';
// import 'dart:typed_data';

// class ProfileSetupController extends GetxController {
//   final ImagePicker picker = ImagePicker();
//   final RxnString selectedImagePath = RxnString();
//   final Rxn<Uint8List> selectedImageBytes = Rxn<Uint8List>();
//   static const String profileImageKey = 'profile_image';

//   Future<void> pickImage(ImageSource source) async {
//     try {
//       final XFile? image = await picker.pickImage(source: source);

//       if (image == null) {
//         return;
//       }
//       final Uint8List bytes = await image.readAsBytes();
//       final String encodedImage = base64Encode(bytes);
//       final SharedPreferences prefs = await SharedPreferences.getInstance();
//       await prefs.setString(profileImageKey, encodedImage);
//       selectedImageBytes.value = bytes;
//       selectedImagePath.value = image.path;
//     } catch (e) {
//       debugPrint('Image picker error: $e');
//     }
//   }

//   Future<void> loadSavedImage() async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     final String? savedImage = prefs.getString(profileImageKey);
//     if (savedImage == null) {
//       return;
//     }

//     selectedImageBytes.value = base64Decode(savedImage);
//   }

//   @override
//   void onInit() {
//     super.onInit();
//     loadSavedImage();
//   }
// }

import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'auth_controller.dart';
import 'api_controller.dart';
import '../constants/api_constants.dart';
import '../view/blood_group_screen.dart';

class ProfileSetupController extends GetxController {
  final bool isEditing;

  ProfileSetupController({this.isEditing = false});

  final ImagePicker picker = ImagePicker();

  final RxnString selectedImagePath = RxnString();
  final Rxn<Uint8List> selectedImageBytes = Rxn<Uint8List>();

  String get profileImageKey {
    String userId = authController.user['id'].toString();
    return 'profile_image_$userId';
  }

  final AuthController authController = Get.find<AuthController>();

  final TextEditingController nameController =
  TextEditingController();

  final TextEditingController dateOfBirthController =
  TextEditingController();

  final TextEditingController genderController =
  TextEditingController();

  final TextEditingController cityController =
  TextEditingController();

  final ApiController apiController = ApiController();
  RxBool isSaving = false.obs;



  // Select image and save it
  Future<void> pickImage(ImageSource source) async {
    try {
      final XFile? image = await picker.pickImage(source: source);

      if (image == null) {
        return;
      }

      // Step 1: Read image bytes
      final Uint8List bytes = await image.readAsBytes();

      // Step 2: Convert bytes into JSON String
      final String encodedImage = jsonEncode(bytes.toList());

      // Step 3: Get SharedPreferences instance
      final SharedPreferences prefs = await SharedPreferences.getInstance();

      // Step 4: Save JSON String
      await prefs.setString(profileImageKey, encodedImage);

      // Step 5: Update GetX variables
      selectedImageBytes.value = bytes;
      authController.profileImageBytes.value = bytes;
      selectedImagePath.value = image.path;
    } catch (e) {
      debugPrint('Image picker error: $e');
    }
  }

  // Retrieve saved image
  Future<void> loadSavedImage() async {
    try {
      // Step 1: Get SharedPreferences instance
      final SharedPreferences prefs = await SharedPreferences.getInstance();

      // Step 2: Retrieve JSON String
      final String? savedImage = prefs.getString(profileImageKey);

      if (savedImage == null) {
        return;
      }

      // Step 3: Decode JSON into List<int>
      final List<int> imageList = List<int>.from(jsonDecode(savedImage));

      // Step 4: Convert List<int> into Uint8List
      selectedImageBytes.value = Uint8List.fromList(imageList);
      authController.profileImageBytes.value = selectedImageBytes.value;
    } catch (e) {
      debugPrint('Load saved image error: $e');
    }
  }


  Future<void> saveProfile() async {
    if (isSaving.value == true) {
      return;
    }
    String name = nameController.text.trim();
    String dateOfBirth = dateOfBirthController.text.trim();
    String gender = genderController.text.trim();
    String city = cityController.text.trim();
    if (name.isEmpty ||
        dateOfBirth.isEmpty ||
        gender.isEmpty ||
        city.isEmpty) {
      Get.snackbar('Profile', 'Fill All the fields');
      return;
    }
    Map<String, dynamic> body = {
      'name': name,
      'dateOfBirth': dateOfBirth,
      'gender': gender,
      'city': city,
    };
    isSaving.value = true;
    try {
      final response = await apiController.patch(
        ApiConstants.me,
        body,
        authController.accessToken,
      );
      if (response['success'] == true) {
        authController.user['name'] = name;
        authController.user['dateOfBirth'] = dateOfBirth;
        authController.user['gender'] = gender;
        authController.user['city'] = city;
        if (isEditing == true) {
          Get.back(result: true);
        } else {
          Get.off(() => BloodGroupScreen());
        }

        Get.snackbar('Profile', 'Profile saved successfully');
      } else {
        Get.snackbar('Profile', 'Profile did not save');
      }
    } catch (error) {
      Get.snackbar('Profile', error.toString());
    } finally {
      isSaving.value = false;
    }

  }

  Future<void> selectDateOfBirth(BuildContext context) async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(2000, 1, 1),
      firstDate: DateTime(1900, 1, 1),
      lastDate: DateTime.now(),
    );

    if (selectedDate == null) {
      return;
    }
    String year = selectedDate.year.toString();
    String month = selectedDate.month.toString();
    String day = selectedDate.day.toString();
    if (month.length == 1) {
      month = '0$month';
    }

    if (day.length == 1) {
      day = '0$day';
    }
    dateOfBirthController.text = '$year-$month-$day';
  }


  void selectGender(String gender) {
    genderController.text = gender;
  }

  @override
  void onInit() {
    super.onInit();

    if (authController.user['name'] != null) {
      nameController.text = authController.user['name'].toString();
    }

    if (authController.user['city'] != null) {
      cityController.text = authController.user['city'].toString();
    }

    if (authController.user['dateOfBirth'] != null) {
      dateOfBirthController.text =
          authController.user['dateOfBirth'].toString();
    }

    if (authController.user['gender'] != null) {
      genderController.text =
          authController.user['gender'].toString();
    }

    loadSavedImage();
  }

  @override
  void onClose() {
    nameController.dispose();
    dateOfBirthController.dispose();
    genderController.dispose();
    cityController.dispose();

    super.onClose();
  }
}
