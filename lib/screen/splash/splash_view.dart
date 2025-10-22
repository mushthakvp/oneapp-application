import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:oneapp/const/colors.dart';
import 'package:oneapp/const/responsive.dart';
import 'package:oneapp/const/route_generate.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.appPrimary,
      body: SafeArea(
        child: Center(
          child: SizedBox(
            height: Responsive.height * 100,
            width: Responsive.width * 60, // Reduced width from 100% to 60%
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FadeInLeftBig(
                  onFinish: (direction) {
                    Get.offAllNamed(RouteGenerate.ecomBottomBarView);
                  },
                  child: Image.asset(
                    "assets/images/appLogo.png",
                    width: 200, // Increased logo width
                    height: 200, // Increased logo height
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
