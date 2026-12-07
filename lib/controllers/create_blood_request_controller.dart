import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'api_controller.dart';
import 'auth_controller.dart';
import '../constants/api_constants.dart';

class CreateBloodRequestController extends GetxController {
  final ApiController apiController = ApiController();

  final AuthController authController = Get.find<AuthController>();

  final RxBool isSubmitting = false.obs;

  final RxBool isEmergency = true.obs;

  void selectRequestType(bool value) {
    isEmergency.value = value;
  }

  // Selection Blood Group
  final RxString selectedBloodGroup = 'O-'.obs;

  final List<String> bloodGroups = [
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-',
  ];

  void selectBloodGroup(String group) {
    selectedBloodGroup.value = group;
  }

  // Unit Field

  final RxInt selectedUnits = 2.obs;
  final List<int> unitOptions = [1, 2, 3, 4, 5];

  void selectUnits(int units) {
    selectedUnits.value = units;
  }

  // Hospital Location

  final TextEditingController hospitalController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  // Need Before - Date & Time

  final Rxn<DateTime> selectedDate = Rxn<DateTime>();

  final Rxn<TimeOfDay> selectedTime = Rxn<TimeOfDay>();

  void selectDate(DateTime date) {
    selectedDate.value = date;
  }

  Future<void> pickDate(BuildContext context) async {
    final DateTime today = DateTime.now();

    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate.value ?? today,
      firstDate: DateTime(today.year, today.month, today.day),
      lastDate: DateTime(today.year + 1, today.month, today.day),
    );

    if (pickedDate != null) {
      selectDate(pickedDate);

      debugPrint("Selected Date: $pickedDate");
    }
  }

  void selectTime(TimeOfDay time) {
    selectedTime.value = time;
  }

  Future<void> pickTime(BuildContext context) async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: selectedTime.value ?? TimeOfDay.now(),
    );

    if (pickedTime != null) {
      selectTime(pickedTime);

      debugPrint(
        "Selected Time: ${pickedTime.hour}:${pickedTime.minute.toString().padLeft(2, '0')}",
      );
    }
  }

  // Patient Details
  final TextEditingController patientDetailsController =
      TextEditingController();

  // Contact Information
  final TextEditingController contactController = TextEditingController();

 

  // Create Blood Request
  Future<void> createRequest() async {
    if (isSubmitting.value == true) {
      return;
    }
   // 1. Collect Form Data
   final hospital = hospitalController.text.trim();
   final city = cityController.text.trim();
   final patientDetails = patientDetailsController.text.trim();
   final contact = contactController.text.trim();

   final date = selectedDate.value;
   final time = selectedTime.value;

// 2. Validate Required Fields
   if (hospital.isEmpty ||
       city.isEmpty ||
       patientDetails.isEmpty ||
       contact.isEmpty ||
       date == null ||
       time == null) {
     Get.snackbar(
       "Missing Information",
       "Please fill all required fields.",
     );
     return;
   }

  // 3. Combine Date & Time
  final needBefore = DateTime(
    date.year,
    date.month,
    date.day,
    time.hour,
    time.minute,
  );

  // 4. Validate Deadline
  if (!needBefore.isAfter(DateTime.now())) {
    Get.snackbar(
      "Invalid Deadline",
      "Please select a future date and time.",
    );
    return;
  }

  // 5. Create Blood Request Model
   Map<String, dynamic> body = {
     'bloodGroup': selectedBloodGroup.value,
     'units': selectedUnits.value,
     'hospital': hospital,
     'city': city,
     'isEmergency': isEmergency.value,
     'needBefore': needBefore.toUtc().toIso8601String(),
     'patientDetails': patientDetails,
     'contact': contact,
   };

   isSubmitting.value = true;

   try {
     final response = await apiController.post(
       ApiConstants.requests,
       body,
       accessToken: authController.accessToken,
     );

     if (response['success'] == true) {
       Get.back(result: true);

       Get.snackbar(
         'Blood Request',
         'Your blood request has been created.',
       );
     } else {
       Get.snackbar(
         'Blood Request',
         'Request create nahi hui.',
       );
     }
   } catch (error) {
     Get.snackbar(
       'Blood Request',
       error.toString(),
     );
   } finally {
     isSubmitting.value = false;
   }
}

  @override
  void onClose() {
    hospitalController.dispose();
    cityController.dispose();
    patientDetailsController.dispose();
    contactController.dispose();
    super.onClose();
  }
}
