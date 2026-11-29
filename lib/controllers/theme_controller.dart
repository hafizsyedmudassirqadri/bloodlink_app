
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThemeController extends GetxController
    with WidgetsBindingObserver {

  // Selected theme: light, dark or system
  final Rx<ThemeMode> selectedMode = ThemeMode.light.obs;

  // Existing ThemeToggle compatibility
  final RxBool isDark = false.obs;

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
    updateDarkStatus();
  }

  // Change App Theme
  void setThemeMode(ThemeMode mode) {
    selectedMode.value = mode;

    updateDarkStatus();

    Get.changeThemeMode(mode);
  }

  // Existing toggle will continue working
  void toggleTheme() {
    if (isDark.value) {
      setThemeMode(ThemeMode.light);
    } else {
      setThemeMode(ThemeMode.dark);
    }
  }

  // Determine actual brightness
  void updateDarkStatus() {
    final systemIsDark =
        WidgetsBinding.instance.platformDispatcher.platformBrightness ==
        Brightness.dark;

    if (selectedMode.value == ThemeMode.system) {
      isDark.value = systemIsDark;
    } else {
      isDark.value = selectedMode.value == ThemeMode.dark;
    }
  }

  // React when phone theme changes
  @override
  void didChangePlatformBrightness() {
    if (selectedMode.value == ThemeMode.system) {
      updateDarkStatus();
    }
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }
}
