import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../const/colors.dart';
import '../../../../../const/common_widgets.dart';
import '../../../../../const/server_client.dart';
import '../../../const/environment.dart';
import '../../coupons/controller/coupon_controller.dart';
import '../model/ecom_cart_model.dart';

class EcomCartController extends GetxController {
  // Use reactive variables for better performance
  final RxBool isLoading = false.obs;
  final RxBool isApiError = false.obs;
  final Rx<EcomCartModel> getEcomCartModel = EcomCartModel().obs;
  Future<void> getCartDataFunction({required BuildContext context}) async {
    isLoading.value = true;
    isApiError.value = false;
    try {
      List response = await ServerClient.get(
        EcomEnvironment.getEcomCart,
        context: context,
      );
      if (response.first >= 200 && response.first < 300) {
        getEcomCartModel.value = EcomCartModel.fromJson(response.last);
        log('Cart data loaded successfully');
      } else {
        log('Cart API error: ${response.last}');
        isApiError.value = true;
      }
    } catch (e) {
      log('Cart error: $e');
      isApiError.value = true;
    } finally {
      isLoading.value = false;
    }
  }

  double count = 1;
  void incrementCount(int index) {
    if (getEcomCartModel.value.cart != null &&
        index < getEcomCartModel.value.cart!.length) {
      getEcomCartModel.value.cart![index].quantity =
          (getEcomCartModel.value.cart![index].quantity ?? 0) + 1;
      getEcomCartModel.refresh();
    }
  }

  void decrementCount(int index) {
    if (getEcomCartModel.value.cart != null &&
        index < getEcomCartModel.value.cart!.length) {
      final currentQuantity = getEcomCartModel.value.cart![index].quantity ?? 0;
      if (currentQuantity > 1) {
        getEcomCartModel.value.cart![index].quantity = currentQuantity - 1;
        getEcomCartModel.refresh();
      }
    }
  }

  Future<void> productCartActionFunction({
    required BuildContext context,
    required String action,
    required String productId,
    required String sizeId,
    required int index,
  }) async {
    try {
      var data = {"productId": productId, "sizeId": sizeId};
      List response = await ServerClient.post(
        EcomEnvironment.ecomCartAction + action,
        context,
        data: data,
        post: true,
      );
      if (response.first >= 200 && response.first < 300) {
        // Refresh cart data after successful action
        await getCartDataFunction(context: context);
      } else {
        toast(
          context,
          title: response.last,
          backgroundColor: AppColor.primaryColor,
        );
      }
    } catch (e) {
      toast(
        context,
        title: 'Something went wrong please check after some time',
        backgroundColor: AppColor.primaryColor,
      );
      isLoading.value = false;
    }
  }

  Future<void> moveToWishListFromCartFunction({
    required BuildContext context,
    required String productId,
  }) async {
    try {
      var data = {"productId": productId};
      List response = await ServerClient.post(
        EcomEnvironment.moveToWishListFromCart,
        context,
        data: data,
        post: true,
      );
      if (response.first >= 200 && response.first < 300) {
        await getCartDataFunction(context: context);
      } else {
        toast(
          context,
          title: response.last,
          backgroundColor: AppColor.primaryColor,
        );
      }
    } catch (e) {
      toast(
        context,
        title: 'Something went wrong please check after some time',
        backgroundColor: AppColor.primaryColor,
      );
      isLoading.value = false;
    }
  }

  Future<void> removeCouponFunction({required BuildContext context}) async {
    try {
      List response = await ServerClient.post(
        EcomEnvironment.removeCoupon,
        context,
        post: false,
      );
      if (response.first >= 200 && response.first < 300) {
        getEcomCartModel.value.couponData = null;
        await getCartDataFunction(context: context);
        final controller = Get.put(CouponController());
        controller.setCouponId();
      } else {
        toast(
          context,
          title: response.last,
          backgroundColor: AppColor.primaryColor,
        );
      }
    } catch (e) {
      toast(
        context,
        title: 'Something went wrong please check after some time',
        backgroundColor: AppColor.primaryColor,
      );
      isLoading.value = false;
    }
  }
}
