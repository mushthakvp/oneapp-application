import 'package:get/get.dart';

class EcomBottomBarController extends GetxController {
  int currentIndex = 0;

  void setBottomBarIndex(int index) {
    currentIndex = index;
    update(['currentIndex']);
  }
}
