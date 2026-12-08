import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../core/responsive.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  final AuthController controller = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: Responsive.w(context, 22),
          vertical: Responsive.h(context, 24),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Full Name
            TextField(
              controller: controller.signupNameController,
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.next,
              style: theme.textTheme.bodyMedium,
              decoration: inputDecoration(
                context,
                'Full Name',
                Icons.person_outline,
              ),
            ),

            SizedBox(height: Responsive.h(context, 14)),

            // Email
            TextField(
              controller: controller.signupEmailController,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              style: theme.textTheme.bodyMedium,
              decoration: inputDecoration(
                context,
                'Email',
                Icons.email_outlined,
              ),
            ),

            SizedBox(height: Responsive.h(context, 14)),

            // Password
            Obx(() {
              return TextField(
                controller: controller.signupPasswordController,
                obscureText: controller.isPasswordHidden.value,
                keyboardType: TextInputType.visiblePassword,
                textInputAction: TextInputAction.next,
                style: theme.textTheme.bodyMedium,
                decoration: inputDecoration(
                  context,
                  'Password',
                  Icons.lock_outline,
                ).copyWith(
                  suffixIcon: IconButton(
                    onPressed: controller.togglePasswordVisibility,
                    icon: Icon(
                      controller.isPasswordHidden.value
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: Responsive.sp(context, 20),
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              );
            }),

            SizedBox(height: Responsive.h(context, 14)),

            // Confirm Password
            Obx(() {
              return TextField(
                controller: controller.signupConfirmPasswordController,
                obscureText: controller.isConfirmPasswordHidden.value,
                keyboardType: TextInputType.visiblePassword,
                textInputAction: TextInputAction.done,
                style: theme.textTheme.bodyMedium,
                decoration: inputDecoration(
                  context,
                  'Confirm Password',
                  Icons.lock_outline,
                ).copyWith(
                  suffixIcon: IconButton(
                    onPressed: controller.toggleConfirmPassword,
                    icon: Icon(
                      controller.isConfirmPasswordHidden.value
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: Responsive.sp(context, 20),
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              );
            }),

            SizedBox(height: Responsive.h(context, 14)),

            // Remember Me and Forgot Password
            Row(
              children: [
                Obx(() {
                  return SizedBox(
                    width: Responsive.w(context, 24),
                    height: Responsive.w(context, 24),
                    child: Checkbox(
                      value: controller.remember.value,
                      onChanged: controller.toggleRememberMe,
                      activeColor: theme.colorScheme.primary,
                      visualDensity: VisualDensity.compact,
                      side: BorderSide(
                        color: isDark
                            ? theme.colorScheme.outlineVariant
                            : const Color(0xFFE1E1E5),
                      ),
                    ),
                  );
                }),

                SizedBox(width: Responsive.w(context, 6)),

                Text(
                  'Remember me',
                  style: theme.textTheme.bodySmall,
                ),

                const Spacer(),

                TextButton(
                  onPressed: () {
                    // Forgot Password later
                  },
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    'Forgot Password?',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: Responsive.h(context, 32)),

            // Create Account Button
            SizedBox(
              width: double.infinity,
              height: Responsive.h(context, 44),
              child: Obx(() {
                return ElevatedButton(
                  onPressed: controller.isLoading.value
                      ? null
                      : controller.signup,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        Responsive.w(context, 10),
                      ),
                    ),
                  ),
                  child: controller.isLoading.value
                      ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                    ),
                  )
                      : Text(
                    'Create an account',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              }),
            ),

            SizedBox(height: Responsive.h(context, 23)),

            Text(
              'Or continue with',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall,
            ),

            SizedBox(height: Responsive.h(context, 20)),

            // Social Buttons
            Row(
              children: [
                Expanded(
                  child: socialButton(
                    context: context,
                    title: 'Google',
                    asset: 'assets/auth/google.png',
                    onPressed: () {
                      Get.snackbar(
                        'Google',
                        'Google Sign-In will be added later.',
                      );
                    },
                  ),
                ),

                SizedBox(width: Responsive.w(context, 5)),

                Expanded(
                  child: socialButton(
                    context: context,
                    title: 'Apple',
                    asset: 'assets/auth/apple.png',
                    imageColor: isDark ? Colors.white : null,
                    onPressed: () {
                      Get.snackbar(
                        'Apple',
                        'Apple Sign-In will be added later.',
                      );
                    },
                  ),
                ),
              ],
            ),

            SizedBox(height: Responsive.h(context, 20)),
          ],
        ),
      ),
    );
  }

  InputDecoration inputDecoration(
      BuildContext context,
      String hint,
      IconData icon,
      ) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return InputDecoration(
      hintText: hint,
      hintStyle: theme.textTheme.bodyMedium?.copyWith(
        color: theme.colorScheme.onSurfaceVariant,
      ),
      prefixIcon: Icon(
        icon,
        size: Responsive.sp(context, 20),
        color: theme.colorScheme.onSurfaceVariant,
      ),
      filled: true,
      fillColor: theme.colorScheme.surface,
      contentPadding: EdgeInsets.symmetric(
        vertical: Responsive.h(context, 14),
        horizontal: Responsive.w(context, 12),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          Responsive.w(context, 10),
        ),
        borderSide: BorderSide(
          color: isDark
              ? theme.colorScheme.outlineVariant
              : const Color(0xFFE1E1E5),
          width: 1,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          Responsive.w(context, 10),
        ),
        borderSide: BorderSide(
          color: theme.colorScheme.primary,
          width: 1.2,
        ),
      ),
    );
  }

  Widget socialButton({
    required BuildContext context,
    required String title,
    required String asset,
    required VoidCallback onPressed,
    Color? imageColor,
  }) {
    final theme = Theme.of(context);

    return SizedBox(
      height: Responsive.h(context, 42),
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: theme.dividerColor),
          padding: EdgeInsets.symmetric(
            horizontal: Responsive.w(context, 8),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              Responsive.w(context, 17),
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              asset,
              width: Responsive.w(context, 30),
              height: Responsive.h(context, 30),
              fit: BoxFit.contain,
              color: imageColor,
            ),

            SizedBox(width: Responsive.w(context, 6)),

            Flexible(
              child: Text(
                title,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}