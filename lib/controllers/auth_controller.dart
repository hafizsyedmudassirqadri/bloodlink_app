import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../view/role_selection_screen.dart';
import 'api_controller.dart';
import '../constants/api_constants.dart';

import 'package:shared_preferences/shared_preferences.dart';

import 'dart:convert';

import '../view/main_navigation_screen.dart';

import '../core/api_exception.dart';
import '../view/auth_screen.dart';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'dart:typed_data';

class AuthController extends GetxController {
  final ApiController apiController = ApiController();
  final FlutterSecureStorage storage = FlutterSecureStorage();
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passController = TextEditingController();

  final TextEditingController signupNameController =
  TextEditingController();

  final TextEditingController signupEmailController =
  TextEditingController();

  final TextEditingController signupPasswordController =
  TextEditingController();

  final TextEditingController signupConfirmPasswordController =
  TextEditingController();

  String accessToken = '';
  String refreshToken = '';
  Map<String, dynamic> user = {};

  final Rxn<Uint8List> profileImageBytes = Rxn<Uint8List>();

  RxBool isLoading = false.obs;
  RxBool isLoggingOut = false.obs;
  RxBool isPasswordHidden = true.obs;
  RxBool isConfirmPasswordHidden = true.obs;
  RxBool remember = false.obs;
  bool isRefreshing = false;
  Future<bool>? refreshTask;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleConfirmPassword() {
    isConfirmPasswordHidden.value =
    !isConfirmPasswordHidden.value;
  }

  void toggleRememberMe(bool? value) {
    if (value == true) {
      remember.value = true;
    } else {
      remember.value = false;
    }
  }

  Future<void> saveTokens() async {
    Map<String, dynamic> tokens = {
      'accessToken': accessToken,
      'refreshToken': refreshToken,
    };

    await storage.write(
      key: 'authTokens',
      value: jsonEncode(tokens),
    );
  }


  Future<void> login() async {
    if (isLoading.value == true) {
      return;
    }
    String email = emailController.text.trim();
    String password = passController.text;

    if (email.isEmpty || password.isEmpty) {
      Get.snackbar("Login", "Email aur password enter karo");
      return;
    }
    Map<String, dynamic> body = {'email': email, 'password': password};
    isLoading.value = true;
    try {
      final response = await apiController.post(ApiConstants.login, body);

      if (response['success'] == true) {
        Map<String, dynamic> data = response['data'];
        accessToken = data['accessToken'];
        refreshToken = data['refreshToken'];
        user = data['user'];

        await saveTokens();

        await loadProfileImage();

        passController.clear();
        isPasswordHidden.value = true;

        final prefs = await SharedPreferences.getInstance();

        if (remember.value == true) {
          await prefs.setString('user', jsonEncode(user));
        } else {
          await prefs.remove('user');
        }

        Get.snackbar('Login', 'Login successful');
        Get.offAll(() => MainNavigationScreen());
      } else {
        Get.snackbar('Login failed', 'Login Unsuccessful');
      }
    } catch (error) {
      Get.snackbar('Login failed', error.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signup() async {

    if (isLoading.value == true) {
      return;
    }
    String name = signupNameController.text.trim();
    String email = signupEmailController.text.trim();
    String password = signupPasswordController.text;
    String confirmPassword =
        signupConfirmPasswordController.text;

    if (name.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      Get.snackbar('Signup', 'Plz Fill all the Fields');
      return;
    }

    if (password != confirmPassword) {
      Get.snackbar('Signup', "The passwords in both fields must be the same.");
      return;
    }

    Map<String, dynamic> body = {
      'name': name,
      'email': email,
      'password': password,
    };

    isLoading.value = true;

    try {
      final response = await apiController.post(
        ApiConstants.signup,
        body,
      );

      if (response['success'] == true) {
        Map<String, dynamic> data = response['data'];

        accessToken = data['accessToken'];
        refreshToken = data['refreshToken'];
        user = data['user'];

        await saveTokens();

        signupPasswordController.clear();
        signupConfirmPasswordController.clear();

        isPasswordHidden.value = true;
        isConfirmPasswordHidden.value = true;

        Get.offAll(() => RoleSelectionScreen());
      } else {
        Get.snackbar('Signup failed', 'The Account could not be opened.');
      }
    } catch (error) {
      Get.snackbar('Signup failed', error.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> performRefresh() async {
    if (isRefreshing == true) {
      return false;
    }

    if (refreshToken.isEmpty) {
      Get.snackbar('Session', 'Try Login Again');
      return false;
    }

    Map<String, dynamic> body = {
      'refreshToken': refreshToken,
    };


    isRefreshing = true;

    try {
      final response = await apiController.post(
        ApiConstants.refresh,
        body,
      );

      if (response['success'] == true) {
        Map<String, dynamic> data = response['data'];

        accessToken = data['accessToken'];
        refreshToken = data['refreshToken'];
        user = data['user'];
        await saveTokens();
        return true;
      } else {
        Get.snackbar('Session', 'Session refresh Unsuccessful');
      }
    } on ApiException catch (error) {
      if (error.statusCode == 401 &&
          error.code == 'SESSION_EXPIRED') {
        await clearSession();
      } else {
        Get.snackbar('Session', error.message);
      }
    } catch (error) {
      Get.snackbar('Session', error.toString());
    } finally {
      isRefreshing = false;
    }

    return false;
  } // refreshSession khatam

  Future<void> clearSession() async {
    accessToken = '';
    refreshToken = '';
    user = {};
    profileImageBytes.value = null;

    emailController.clear();
    passController.clear();

    signupNameController.clear();
    signupEmailController.clear();
    signupPasswordController.clear();
    signupConfirmPasswordController.clear();

    remember.value = false;
    isPasswordHidden.value = true;
    isConfirmPasswordHidden.value = true;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user');

    await storage.delete(key: 'authTokens');

    Get.offAll(() => const AuthScreen());
  } // clearSession khatam


  Future<void> checkSession() async {
    try {
      final savedTokens = await storage.read(
        key: 'authTokens',
      );

      if (savedTokens == null) {
        Get.offAll(() => const AuthScreen());
        return;
      }

      Map<String, dynamic> tokens = jsonDecode(savedTokens);

      accessToken = tokens['accessToken'];
      refreshToken = tokens['refreshToken'];

      if (refreshToken.isEmpty) {
        await clearSession();
        return;
      }

      bool refreshed = await performRefresh();

      if (refreshed == true) {
        Get.offAll(() => MainNavigationScreen());
        return;
      }


      if (refreshToken.isEmpty) {
        return;
      }

      showSessionRetry();
    } catch (error) {
      showSessionRetry();
    }
  }


  Future<void> logout() async {
    if (isLoggingOut.value == true) {
      return;
    }

    Map<String, dynamic> body = {};

    isLoggingOut.value = true;

    try {
      final response = await apiController.post(
        ApiConstants.logout,
        body,
        accessToken: accessToken,
      );
      if (response['success'] == true &&
          response['data']['loggedOut'] == true) {
        await clearSession();
      } else {
        Get.snackbar('Logout', 'Logout Unsuccessful');
      }
    } on ApiException catch (error) {
if (error.statusCode == 401 &&
error.code == 'UNAUTHENTICATED') {
await clearSession();
} else {
Get.snackbar('Logout', error.message);
}
} catch (error) {
      Get.snackbar('Logout', error.toString());
    } finally {
      isLoggingOut.value = false;
    }
  }

  Future<void> loadProfileImage() async {
    profileImageBytes.value = null;

    if (user['id'] == null) {
      return;
    }

    String userId = user['id'].toString();
    String key = 'profile_image_$userId';

    try {
      final prefs = await SharedPreferences.getInstance();

      String? savedImage = prefs.getString(key);

      if (savedImage == null) {
        return;
      }

      List<int> imageList = List<int>.from(jsonDecode(savedImage));

      profileImageBytes.value = Uint8List.fromList(imageList);
    } catch (error) {
      debugPrint('Saved profile photo load nahi hui: $error');
    }
  }


  void showSessionRetry() {
    Get.defaultDialog(
      title: 'Do not check Session',
      middleText: 'check the Connection and try again.',
      barrierDismissible: false,
      textConfirm: 'Retry',
      onConfirm: () {
        Get.back();
        checkSession();
      },
    );
  }

  @override
  void onReady() {
    super.onReady();
    checkSession();
  }
} // AuthController class khatam

