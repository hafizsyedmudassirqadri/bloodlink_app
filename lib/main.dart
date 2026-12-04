
// import 'package:bloodlink/view/blood_request_details_screen.dart';
// import 'package:bloodlink/view/splash_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// import 'app/app_theme.dart';
// import 'controllers/theme_controller.dart';

// void main() {
//   Get.put(ThemeController(), permanent: true);
//   runApp(const BloodLinkApp());
// }

// class BloodLinkApp extends StatelessWidget {
//   const BloodLinkApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MediaQuery.fromView(
//       view: WidgetsBinding.instance.platformDispatcher.views.first,
//       child: Builder(
//         builder: (context) {
//           return GetMaterialApp(
//             debugShowCheckedModeBanner: false,
//             title: 'BloodLink',
//             theme: AppTheme.lightTheme(context),
//             darkTheme: AppTheme.darkTheme(context),
//             themeMode: ThemeMode.light,
//             home: SplashScreen(),
//             // home: BloodRequestDetailsScreen(),
//           );
//         },
//       ),
//     );
//   }
// }





import 'package:bloodlink/view/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app/app_theme.dart';
import 'controllers/theme_controller.dart';
import 'controllers/auth_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Register ThemeController once for entire app
  final themeController = Get.put(ThemeController(), permanent: true);

  await themeController.restoreThemeMode();

  Get.put(AuthController(), permanent: true);

  runApp(const BloodLinkApp());
}

class BloodLinkApp extends StatelessWidget {
  const BloodLinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController =
        Get.find<ThemeController>();

    return MediaQuery.fromView(
      view: WidgetsBinding.instance.platformDispatcher.views.first,

      child: Builder(
        builder: (context) {
          // Rebuild app when selected theme changes
          return Obx(
            () => GetMaterialApp(
              debugShowCheckedModeBanner: false,

              title: 'BloodLink',

              // Existing AppTheme class
              theme: AppTheme.lightTheme(context),

              darkTheme: AppTheme.darkTheme(context),

              // Dynamic theme selection
              themeMode: themeController.selectedMode.value,

              home: SplashScreen(),
            ),
          );
        },
      ),
    );
  }
}
