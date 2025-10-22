import 'package:get/get.dart';
import 'package:oneapp/screen/ecommerce/screen/edit_profile/view/edit_profile_view.dart';
import 'package:oneapp/screen/splash/splash_view.dart';

import '../screen/ecommerce/screen/bottom_bar/view/ecom_bottom_bar_view.dart';

class RouteGenerate {
  /* Ecommerce */
  static const String ecomBottomBarView = '/ecomBottomBarView';
  /* PROFILE */
  static const editProfileView = '/editProfileView';
  static const String splashView = '/splashView';

  static final routes = [
    /* Ecommerce */
    GetPage(
      name: ecomBottomBarView,
      page: () => const EcomBottomBarView(),
      transition: Transition.circularReveal,
    ),
    /* PROFILE */
    GetPage(
      name: editProfileView,
      page: () => const EditProfileView(),
      transition: Transition.circularReveal,
    ),
    GetPage(
      name: splashView,
      page: () => const SplashView(),
      transition: Transition.circularReveal,
    ),
  ];
}
