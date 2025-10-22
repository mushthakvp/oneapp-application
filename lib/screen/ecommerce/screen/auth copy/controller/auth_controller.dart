// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../const/app_pref.dart';
import '../../../../../const/colors.dart';
import '../../../../../const/route_generate.dart';
import '../../../../../const/server_client.dart';
import '../../../../../const/urls.dart';
import '../view/login_view.dart';

class AuthController extends GetxController {
  @override
  void onInit() {
    setUserLoggedFn();
    super.onInit();
  }

  clearControllers() {
    emailController.clear();
  }

  TextEditingController emailController = TextEditingController();
  bool isLoading = false;
  bool isUserLogged = false;
  String otp = '';

  setUserLoggedFn() {
    if (AppPref.userToken != '') {
      isUserLogged = true;
      update(["isUserLogged"]);
    } else {
      isUserLogged = false;
      update(["isUserLogged"]);
    }
  }

  Future<void> sendOTPFn() async {
    try {
      isLoading = true;
      update(['isLoading']);
      var data = {"email": emailController.text};
      List response = await ServerClient.post(
        Urls.sendOtp,
        Get.context!,
        data: data,
        post: true,
      );

      if (response.first >= 200 && response.first < 300) {
        Get.back();
        otpDialogPopUp(context: Get.context!);
        isLoading = false;
        update(['isLoading']);
      } else {
        isLoading = false;
        update(['isLoading']);

        Get.snackbar(
          'Error',
          response.last,
          backgroundColor: Colors.red,
        );
      }
    } catch (e) {
      debugPrint('error in send otp $e');
      Get.snackbar(
        'Error',
        'Something went wrong',
        backgroundColor: Colors.red,
      );
      isLoading = false;

      update(['isLoading']);
    } finally {
      isLoading = false;
      update(['isLoading']);
    }
  }

  bool verifyLoading = false;

  Future<void> verifyOTPFn() async {
    try {
      verifyLoading = true;
      update(['verifyLoading']);
      // String? token = await BackgroundNt.getToken();
      var data = {
        "email": emailController.text,
        "otp": otp,
        // "firebaseToken": token?.trim().isEmpty == true ? "null" : token?.trim(),
        'firebaseToken': 'null',
      };
      List response = await ServerClient.post(Urls.verifyOtp, Get.context!, post: true, data: data);
      if (response.first >= 200 && response.first < 300) {
        AppPref.userToken = response.last["token"];
        setUserLoggedFn();
        Get.snackbar(
          'Success',
          'Login Successfully',
          backgroundColor: Colors.green,
          colorText: AppColor.white,
        );
        Get.offAllNamed(RouteGenerate.ecomBottomBarView);

        verifyLoading = false;
        update(['verifyLoading']);
      } else {
        verifyLoading = false;
        update(['verifyLoading']);
        Get.snackbar(
          'Error',
          response.last,
          backgroundColor: Colors.red,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Something went wrong please check after some tome $e',
        backgroundColor: Colors.red,
      );
      verifyLoading = false;
      update(['verifyLoading']);
    } finally {
      verifyLoading = false;
      update(['verifyLoading']);
    }
  }
}
