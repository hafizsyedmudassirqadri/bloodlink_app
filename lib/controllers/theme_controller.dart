
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends GetxController
    with WidgetsBindingObserver {

  static const String _themeModeKey = 'theme_mode';
  Future<void> _pendingThemeSave = Future<void>.value();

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
    _pendingThemeSave = _pendingThemeSave.then((_) => _saveThemeMode(mode));
  }

  Future<void> restoreThemeMode() async {
    Object? savedMode;
    try {
      final prefs = await SharedPreferences.getInstance();
      savedMode = prefs.get(_themeModeKey);
    } catch (error) {
      debugPrint('Failed to read the saved theme mode: $error');
    }

    selectedMode.value = switch (savedMode) {
      'dark' => ThemeMode.dark,
      'system' => ThemeMode.system,
      _ => ThemeMode.light,
    };
    updateDarkStatus();
  }

  Future<void> _saveThemeMode(ThemeMode mode) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = await prefs.setString(_themeModeKey, mode.name);
      if (!saved) {
        debugPrint('Failed to save the selected theme mode.');
      }
    } catch (error) {
      debugPrint('Failed to save the selected theme mode: $error');
    }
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
