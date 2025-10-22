import 'package:get/get.dart';
import 'package:oneapp/screen/ecommerce/screen/auth%20copy/controller/auth_controller.dart';
import 'package:oneapp/screen/ecommerce/screen/edit_profile/controller/edit_profile_controller.dart';
import 'package:oneapp/screen/ecommerce/screen/profile/controller/profile_controller.dart';

import '../screen/ecommerce/screen/bottom_bar/controller/ecom_bottom_controller.dart';
import '../screen/ecommerce/screen/cart/controller/ecom_cart_controller.dart';
import '../screen/ecommerce/screen/home/controller/ecom_home_controller.dart';
import '../screen/ecommerce/screen/over_view/controller/over_view_controller.dart';
import '../screen/ecommerce/screen/search/controller/ecom_search_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(EcomOverViewController());
    Get.put(EcomBottomBarController());
    Get.put(EcomSearchController());
    Get.put(EcomCartController());
    Get.put(EcomUserProfileController());
    Get.put(AuthController());
    Get.put(EditProfileController());
    Get.put(EcomHomeController());
  }
}
