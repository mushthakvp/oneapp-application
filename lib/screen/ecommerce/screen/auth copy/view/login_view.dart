// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/route_manager.dart';
import 'package:pinput/pinput.dart';

import '../../../../../const/app_pref.dart';
import '../../../../../const/colors.dart';
import '../../../../../const/common_widgets.dart';
import '../../../../../const/responsive.dart';
import '../controller/auth_controller.dart';

final controller = Get.put(AuthController());

Future<dynamic> loginPopUp({
  required BuildContext context,
}) {
  return showModalBottomSheet(
      scrollControlDisabledMaxHeightRatio: 0.8,
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(40),
      ),
      builder: (context) {
        return GetBuilder(
            init: controller,
            id: 'isLoading',
            builder: (obj) {
              return Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  height: Responsive.height * 50,
                  width: Responsive.width * 100,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xff1c1c84),
                        Color(0xffFFFFFF),
                      ],
                    ),
                    // gradient: const LinearGradient(colors: [
                    //   AppColor.appPrimary,
                    //   AppColor.white,
                    //   AppColor.white,
                    // ]),
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.center,
                      //   children: [
                      //     // SvgPicture.string(curtainsLogo),
                      //     SizedBox(width: 10),
                      //     text(
                      //       text: 'ADAM CURTAINS',
                      //       color: AppColor.black,
                      //       textAlign: TextAlign.center,
                      //       size: 12,
                      //       fontFamily: GoogleFonts.inter().fontFamily,
                      //       fontWeight: FontWeight.w700,
                      //     ),
                      //   ],
                      // ),
                      SizedBox(height: 52),
                      text(
                        text: 'Create Your Account to Get Started',
                        color: AppColor.white,
                        textAlign: TextAlign.center,
                        size: 30,
                        fontWeight: FontWeight.w700,
                      ),
                      SizedBox(height: Responsive.height * 1),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40),
                        child: text(
                          text: 'Log in to your account to continue where you left off.',
                          color: AppColor.white.withOpacity(.6),
                          size: 16,
                          textAlign: TextAlign.center,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      SizedBox(height: Responsive.height * 2.4),
                      buildCommonTextFormField(
                        bgColor: AppColor.white,
                        hintText: "Enter Your Email Address",
                        hintTextColor: AppColor.black.withOpacity(.4),
                        color: AppColor.black,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        controller: obj.emailController,
                        context: context,
                        // prefixIcon: Padding(
                        //   padding: const EdgeInsets.all(16.0),
                        //   child: SvgPicture.string(
                        //     emailSvg,
                        //     width: 20,
                        //     height: 20,
                        //   ),
                        // ),
                      ),
                      SizedBox(height: Responsive.height * 3.7),
                      button(
                        isLoading: obj.isLoading,
                        name: "Login",
                        onTap: () async {
                          obj.sendOTPFn();
                        },
                        color: AppColor.appPrimary,
                        borderColor: AppColor.appPrimary,
                        textColor: AppColor.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                        width: Responsive.width * 100,
                        height: 56,
                        borderRadius: BorderRadius.circular(8),
                      )
                    ],
                  ),
                ),
              );
            });
      });
}

Future<dynamic> otpDialogPopUp({
  required BuildContext context,
}) {
  return showModalBottomSheet(
      scrollControlDisabledMaxHeightRatio: 0.8,
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(40),
      ),
      builder: (context) {
        return GetBuilder(
            init: controller,
            id: 'verifyLoading',
            builder: (obj) {
              return Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  height: Responsive.height * 50,
                  width: Responsive.width * 100,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xff1c1c84),
                        Color(0xffFFFFFF),
                      ],
                    ),
                    color: AppColor.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),
                  ),
                  child: Column(
                    children: [
                      // SizedBox(height: Responsive.height * .5),
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.center,
                      //   children: [
                      //     // SvgPicture.string(curtainsLogo),
                      //     SizedBox(width: 10),
                      //     text(
                      //       text: 'ADAM CURTAINS',
                      //       color: AppColor.black,
                      //       textAlign: TextAlign.center,
                      //       size: 12,
                      //       fontFamily: GoogleFonts.inter().fontFamily,
                      //       fontWeight: FontWeight.w700,
                      //     ),
                      //   ],
                      // ),
                      SizedBox(height: 52),
                      text(
                        text: 'Enter OTP to Verify',
                        color: AppColor.black,
                        textAlign: TextAlign.center,
                        size: 30,
                        fontWeight: FontWeight.w700,
                      ),
                      SizedBox(height: Responsive.height * 3),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: text(
                          text: "We've sent a One-Time Password to your Email Address. Please enter it to proceed.",
                          color: AppColor.black.withOpacity(.6),
                          size: 16,
                          textAlign: TextAlign.center,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      SizedBox(height: Responsive.height * 2.4),
                      Pinput(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        length: 6,
                        focusedPinTheme: PinTheme(
                          height: 56,
                          width: 59,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Colors.red.withOpacity(0.1),
                            border: Border.all(
                              color: AppColor.appPrimary,
                            ),
                          ),
                        ),
                        defaultPinTheme: PinTheme(
                          height: 56,
                          width: 59,
                          decoration: BoxDecoration(
                            // color: AppColor.darkBlue.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                            color: Color(0xffFFFDFA),
                          ),
                        ),
                        pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                        showCursor: true,
                        onCompleted: (pin) {
                          obj.otp = pin;
                        },
                        errorPinTheme: PinTheme(
                          height: 56,
                          width: 59,
                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Colors.red.withOpacity(0.4),
                            ),
                          ),
                        ),
                        errorText: 'Entered pin is incorrect',
                        errorTextStyle: const TextStyle(
                          color: AppColor.appPrimary,
                          fontSize: 12,
                        ),
                        onTapOutside: (_) {
                          FocusScope.of(context).unfocus();
                        },
                        pinAnimationType: PinAnimationType.fade,
                        submittedPinTheme: PinTheme(
                          height: 70,
                          width: 70,
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Colors.green.withOpacity(.4),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: Responsive.height * 3.7),
                      button(
                        isLoading: obj.verifyLoading,
                        name: "Verify",
                        onTap: () async {
                          controller.verifyOTPFn();
                        },
                        color: AppColor.appPrimary,
                        borderColor: AppColor.appPrimary,
                        textColor: AppColor.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                        width: Responsive.width * 100,
                        height: 56,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      SizedBox(height: Responsive.height * 1),
                    ],
                  ),
                ),
              );
            });
      });
}

Widget commonProfileButton(
    {required String title, required dynamic Function()? onTap, Color? bgColor, Color? textColor}) {
  return button(
    name: title,
    onTap: onTap,
    color: bgColor ?? AppColor.white,
    borderColor: AppColor.appPrimary,
    textColor: textColor ?? AppColor.appPrimary,
    fontWeight: FontWeight.w600,
    fontSize: 18,
    width: Responsive.width * 50,
    height: 54,
    borderRadius: BorderRadius.circular(
      100,
    ),
  );
}

Future<dynamic> logoutPopUp({
  required BuildContext context,
}) {
  return showModalBottomSheet(
      scrollControlDisabledMaxHeightRatio: 0.8,
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          height: Responsive.height * 25,
          width: Responsive.width * 100,
          decoration: BoxDecoration(
            color: AppColor.white,
            borderRadius: BorderRadius.circular(40),
          ),
          child: Column(
            children: [
              text(
                text: 'Log Out',
                color: AppColor.black,
                size: 20,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: Responsive.height * 3.7),
              text(
                text: 'Are you sure want to log out ?',
                color: AppColor.black,
                size: 18,
                fontWeight: FontWeight.w400,
              ),
              SizedBox(height: Responsive.height * 3.7),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: commonProfileButton(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      title: "Cancel",
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: commonProfileButton(
                      onTap: () async {
                        AppPref.clear();
                        AppPref.userToken = '';
                        controller.setUserLoggedFn();
                        Navigator.pop(context);
                      },
                      title: "Yes, Logout",
                      bgColor: AppColor.appPrimary,
                      textColor: AppColor.white,
                    ),
                  ),
                ],
              )
            ],
          ),
        );
      });
}
