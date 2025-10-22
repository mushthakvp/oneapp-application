import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import 'const/app_pref.dart';
import 'const/binding.dart';
import 'const/colors.dart';
import 'const/responsive.dart';
import 'const/route_generate.dart';

// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   await Firebase.initializeApp();
// }

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppPref.init();
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // await BackgroundNt.init();
  // FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  InitialBinding().dependencies();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return OrientationBuilder(
          builder: (context, orientation) {
            Responsive().init(constraints, orientation);
            return GetMaterialApp(
              debugShowCheckedModeBanner: false,
              theme: ThemeData(
                scaffoldBackgroundColor: AppColor.scaffoldColor,
                appBarTheme: const AppBarTheme(
                  surfaceTintColor: AppColor.appPrimary,
                  backgroundColor: AppColor.backgroundColor,
                  elevation: 0,
                ),
              ),
              getPages: RouteGenerate.routes,
              initialRoute: RouteGenerate.splashView,
            );
          },
        );
      },
    );
  }
}
