// import 'package:flutter/material.dart';

// import '../core/responsive.dart';
// import '../widgets/theme_toggle.dart';

// class SettingsScreen extends StatelessWidget {
//   const SettingsScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final isDark = theme.brightness == Brightness.dark;

//     return Scaffold(
//       backgroundColor: theme.scaffoldBackgroundColor,

//       appBar: AppBar(
//         title: Text(
//           'Settings',
//           style: theme.textTheme.headlineMedium?.copyWith(
//             fontSize: Responsive.sp(context, 21),
//             fontWeight: FontWeight.bold,
//           ),
//         ),

//         backgroundColor: theme.scaffoldBackgroundColor,
//         foregroundColor: theme.colorScheme.onSurface,
//         elevation: 0,
//       ),

//       body: SafeArea(
//         child: Padding(
//           padding: EdgeInsets.symmetric(
//             horizontal: Responsive.w(context, 22),
//             vertical: Responsive.h(context, 24),
//           ),

//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'Appearance',
//                 style: theme.textTheme.headlineMedium?.copyWith(
//                   fontSize: Responsive.sp(context, 20),
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),

//               SizedBox(height: Responsive.h(context, 16)),

//               Container(
//                 width: double.infinity,

//                 padding: EdgeInsets.symmetric(
//                   horizontal: Responsive.w(context, 12),
//                   vertical: Responsive.h(context, 18),
//                 ),

//                 decoration: BoxDecoration(
//                   color: theme.colorScheme.surface,

//                   borderRadius: BorderRadius.circular(
//                     Responsive.w(context, 12),
//                   ),

//                   border: Border.all(
//                     color: theme.dividerColor,
//                   ),
//                 ),

//                 child: Row(
//                   children: [
//                     Icon(
//                       isDark
//                           ? Icons.dark_mode_outlined
//                           : Icons.light_mode_outlined,
//                       color: theme.colorScheme.primary,
//                     ),

//                     SizedBox(width: Responsive.w(context, 10)),

//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             'App Theme',
//                             style: theme.textTheme.bodyMedium?.copyWith(
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),

//                           Text(
//                             isDark ? 'Dark Mode' : 'Light Mode',
//                             style: theme.textTheme.bodySmall,
//                           ),
//                         ],
//                       ),
//                     ),

//                     // Existing reusable toggle
//                     const ThemeToggle(),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:bloodlink/constants/app_colors.dart';
import 'package:bloodlink/controllers/theme_controller.dart';
import 'package:bloodlink/core/responsive.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final ThemeController controller = Get.find<ThemeController>();

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      // AppBar
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: true,

        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(
            Icons.arrow_back,
            color: theme.colorScheme.onSurface,
            size: Responsive.sp(context, 25),
          ),
        ),

        title: Text(
          "Settings",
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.onSurface,
            fontSize: Responsive.sp(context, 22),
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Responsive.w(context, 24),
              vertical: Responsive.h(context, 24),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Appearance Heading
                Text(
                  "Appearance",
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onSurface,
                    fontSize: Responsive.sp(context, 18),
                  ),
                ),

                SizedBox(height: Responsive.h(context, 20)),

                // Reactive Theme Options
                Obx(() {
                  final selectedMode = controller.selectedMode.value;

                  return Column(
                    children: [
                      // Light Mode
                      themeOption(
                        context: context,
                        title: "Light Mode",
                        isSelected: selectedMode == ThemeMode.light,
                        onTap: () {
                          controller.setThemeMode(ThemeMode.light);
                        },
                      ),

                      SizedBox(height: Responsive.h(context, 8)),

                      // Dark Mode
                      themeOption(
                        context: context,
                        title: "Dark Mode",
                        isSelected: selectedMode == ThemeMode.dark,
                        onTap: () {
                          controller.setThemeMode(ThemeMode.dark);
                        },
                      ),

                      SizedBox(height: Responsive.h(context, 8)),

                      // System Default
                      themeOption(
                        context: context,
                        title: "System Default",
                        isSelected: selectedMode == ThemeMode.system,
                        onTap: () {
                          controller.setThemeMode(ThemeMode.system);
                        },
                      ),
                    ],
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Reusable Theme Option Widget
  Widget themeOption({
    required BuildContext context,
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(Responsive.w(context, 12)),

      child: Container(
        width: double.infinity,
        height: Responsive.h(context, 48),

        padding: EdgeInsets.symmetric(horizontal: Responsive.w(context, 14)),

        decoration: BoxDecoration(
          color: theme.brightness == Brightness.light
              ? const Color(0xFFF7F9FC)
              : theme.colorScheme.surface,

          borderRadius: BorderRadius.circular(Responsive.w(context, 12)),

          border: Border.all(color: theme.dividerColor, width: 1),
        ),

        child: Row(
          children: [
            // Option Title
            Expanded(
              child: Text(
                title,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface,
                  fontWeight: FontWeight.w500,
                  fontSize: Responsive.sp(context, 15),
                ),
              ),
            ),

            // Custom Radio Indicator
            Container(
              width: Responsive.w(context, 20),
              height: Responsive.w(context, 20),

              decoration: BoxDecoration(
                shape: BoxShape.circle,

                color: isSelected ? AppColors.primary : Colors.transparent,

                border: Border.all(
                  color: isSelected ? AppColors.primary : theme.dividerColor,
                  width: 1.5,
                ),
              ),

              child: isSelected
                  ? Icon(
                      Icons.check,
                      size: Responsive.sp(context, 13),
                      color: Colors.white,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
