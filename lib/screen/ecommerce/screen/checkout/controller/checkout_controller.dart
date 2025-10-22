// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';

import '../../../../../const/app_pref.dart';
import '../../../../../const/colors.dart';
import '../../../../../const/common_widgets.dart';
import '../../../../../const/server_client.dart';
import '../../../const/environment.dart';
import '../../../web_view_payment/web_view_payment.dart';
import '../../order_history_detail/view/success_order_view.dart';
// import 'package:razorpay_flutter/razorpay_flutter.dart';

class CheckoutController extends GetxController {
  //-----------------------------------Location------------------------------------------

  Position? position;

  Future<bool> _checkLocationEnabled() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    return serviceEnabled;
  }

  Future<LocationPermission> _checkAndRequestPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    return permission;
  }

  Future<void> getCurrentLocation() async {
    await _checkLocationEnabled();
    await _checkAndRequestPermission();
    position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.bestForNavigation,
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        distanceFilter: 0,
      ),
    );
    log(position.toString());
  }

  // //--------------------------------------Location Ending----------------------------------

  bool isLoading = false;

  String orderId = '';

  String addressId = '';
  void setAddressId(String address) {
    addressId = address;
    update(["addressId"]);
  }

  Future<void> bookDoctorSlotFunction({
    required BuildContext context,
  }) async {
    try {
      var data = {
        "shippingAddress": addressId,
      };
      log(data.toString());
      log(AppPref.userToken);
      List response = await ServerClient.post(EcomEnvironment.initiateCheckout + selectedPaymentMethod, context,
          data: data, post: true);
      log("orderId ${response.last}");
      if (response.first >= 200 && response.first < 300) {
        if (selectedPaymentMethod == 'wallet') {
          orderId = response.last["orderId"];
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) {
                return OrderSuccessView(
                  orderId: orderId,
                );
              },
            ),
          );
          isLoading = false;
          update(["isLoading"]);
        } else {
          orderId = response.last["orderId"];
          log("orderId $orderId");
          navigateToStripeCheckout(
            context,
            response.last['url'],
            response.last['success_url'],
            response.last['cancel_url'],
          );
        }
      } else {
        toast(context, title: response.last, backgroundColor: AppColor.redColor);
      }
    } catch (e) {
      toast(context, title: 'Something went wrong please check after some tome', backgroundColor: AppColor.redColor);

      debugPrint(e.toString());
      // Handle error
    } finally {
      update();
    }
  }

  void navigateToStripeCheckout(
    BuildContext context,
    String checkoutUrl,
    String successUrl,
    String cancelUrl,
  ) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => StripeCheckoutWeb(
          checkoutUrl: checkoutUrl,
          successUrl: successUrl,
          cancelUrl: cancelUrl,
          onSuccess: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) {
                  return OrderSuccessView(
                    orderId: orderId,
                  );
                },
              ),
            );
            isLoading = false;
            update(["isLoading"]);
          },
          onCancel: () {
            Navigator.of(context).pop();
          },
        ),
      ),
    );
  }

  String selectedPaymentMethod = 'paypal';
  void setSelectedPaymentTypeFn(String value) {
    selectedPaymentMethod = value;
    update();
  }
}
