import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/instance_manager.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../const/colors.dart';
import '../../../../../const/responsive.dart';
import '../../../const/svg_images.dart';
import '../../cart/view/my_cart_view.dart';
import '../../categories/view/categories_view.dart';
import '../../home/view/ecom_home_view.dart';
import '../../profile/view/profile_view.dart';
import '../controller/ecom_bottom_controller.dart';
import 'widget/custom_painter_bottom.dart';

class EcomBottomBarView extends StatefulWidget {
  const EcomBottomBarView({super.key});

  @override
  State<EcomBottomBarView> createState() => _EcomBottomBarViewState();
}

class _EcomBottomBarViewState extends State<EcomBottomBarView> {
  final controller = Get.find<EcomBottomBarController>();

  List<Widget> bodyList = [
    const EcomHomeView(),
    const CategoriesView(),
    const MyCartView(backButton: false),
    const ProfileView(),
  ];
  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return GetBuilder(
      id: 'currentIndex',
      init: controller,
      builder: (updater) {
        return Scaffold(
          body: Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                child: SizedBox(
                  height: Responsive.height * 100,
                  width: Responsive.width * 100,
                  child: bodyList[updater.currentIndex],
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                child: SizedBox(
                  width: size.width,
                  height: 80,
                  child: Stack(
                    children: [
                      CustomPaint(
                        size: Size(size.width, 90),
                        painter: BNBCustomPainter(),
                      ),
                      Center(
                        heightFactor: 0.4,
                        child: Image.asset(
                          'assets/images/logo.png',
                          width: 50,
                          height: 50,
                        ),
                      ),
                      SizedBox(
                        width: size.width,
                        height: 90,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            // Home
                            IconButton(
                              onPressed: () {
                                controller.setBottomBarIndex(0);
                              },
                              icon: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SvgPicture.string(
                                    updater.currentIndex == 0
                                        ? SvgCodes.activeHomeSvg
                                        : SvgCodes.inActiveHomeSvg,
                                    color: updater.currentIndex == 0
                                        ? AppColor.primaryColor
                                        : AppColor.bluishGrey,
                                  ),
                                  pointFiveSpacer(),
                                  commonText(
                                    "Home",
                                    updater.currentIndex == 0
                                        ? AppColor.primaryColor
                                        : AppColor.bluishGrey,
                                  ),
                                ],
                              ),
                            ),
                            // Categories
                            IconButton(
                              onPressed: () {
                                controller.setBottomBarIndex(1);
                              },
                              icon: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SvgPicture.string(
                                    updater.currentIndex == 1
                                        ? SvgCodes.activeCategorySvg
                                        : SvgCodes.inActiveCategorySvg,
                                    color: updater.currentIndex == 1
                                        ? AppColor.primaryColor
                                        : AppColor.bluishGrey,
                                  ),
                                  pointFiveSpacer(),
                                  commonText(
                                    "Categories",
                                    updater.currentIndex == 1
                                        ? AppColor.primaryColor
                                        : AppColor.bluishGrey,
                                  ),
                                ],
                              ),
                            ),
                            // Spacer for center logo
                            SizedBox(width: 60),
                            // Cart
                            IconButton(
                              onPressed: () {
                                controller.setBottomBarIndex(2);
                              },
                              icon: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SvgPicture.string(
                                    updater.currentIndex == 2
                                        ? SvgCodes.activeCartSvg
                                        : SvgCodes.inActiveCartSvg,
                                    color: updater.currentIndex == 2
                                        ? AppColor.primaryColor
                                        : AppColor.bluishGrey,
                                  ),
                                  pointFiveSpacer(),
                                  commonText(
                                    "Cart",
                                    updater.currentIndex == 2
                                        ? AppColor.primaryColor
                                        : AppColor.bluishGrey,
                                  ),
                                ],
                              ),
                            ),
                            // Profile
                            IconButton(
                              onPressed: () {
                                controller.setBottomBarIndex(3);
                              },
                              icon: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SvgPicture.string(
                                    updater.currentIndex == 3
                                        ? SvgCodes.userTappedSvg
                                        : SvgCodes.userUnTappedSvg,
                                    color: updater.currentIndex == 3
                                        ? AppColor.primaryColor
                                        : AppColor.bluishGrey,
                                  ),
                                  pointFiveSpacer(),
                                  commonText(
                                    "Profile",
                                    updater.currentIndex == 3
                                        ? AppColor.primaryColor
                                        : AppColor.bluishGrey,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  SizedBox pointFiveSpacer() => SizedBox(width: Responsive.width * .5);

  Text commonText(String text, Color color) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        fontFamily: GoogleFonts.urbanist().fontFamily,
        color: color,
      ),
    );
  }
}
