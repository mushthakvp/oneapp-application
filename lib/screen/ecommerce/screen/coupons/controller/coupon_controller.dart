import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../const/colors.dart';
import '../../../../../const/common_widgets.dart';
import '../../../../../const/server_client.dart';
import '../../../const/environment.dart';
import '../../cart/controller/ecom_cart_controller.dart';
import '../model/coupon_model.dart';

class CouponController extends GetxController {
  final couponApplyController = TextEditingController();

  bool isLoading = false;
  EcomCouponModel getCouponModel = EcomCouponModel();
  List<EcomCoupon> ecomCouponList = <EcomCoupon>[];
  bool hasMoreData = true;
  int currentPage = 1;
  int itemsPerPage = 10;
  bool isPageDataEmpty = false;

  Future<void> getCouponsFunction({
    required BuildContext context,
    bool isLoadMore = false,
  }) async {
    if (!isLoadMore) {
      currentPage = 1;
      ecomCouponList.clear();
    }
    if (!hasMoreData) return;
    isLoading = true;
    update(['isLoading']);
    try {
      List response = await ServerClient.get(
        '${EcomEnvironment.getCoupon}?page=$currentPage&limit=$itemsPerPage',
        context: context,
      );
      if (response.first >= 200 && response.first < 300) {
        getCouponModel = EcomCouponModel.fromJson(response.last);

        ecomCouponList.addAll(getCouponModel.coupons ?? []);
        final totalPages = getCouponModel.totalPages ?? 0;
        hasMoreData = currentPage < totalPages;
        if (getCouponModel.coupons?.isEmpty == true) {
          isPageDataEmpty = true;
          update(['isLoading']);
        } else {
          isPageDataEmpty = false;
          update(['isLoading']);
        }

        if (hasMoreData) {
          currentPage++;
        }
      }
      isLoading = false;
      update(['isLoading']);
    } catch (e) {
      isLoading = false;
      update(['isLoading']);
    } finally {
      isLoading = false;
      update(['isLoading']);
    }
  }

  void clearAllVariables() {
    isLoading = false;
    hasMoreData = true;
    currentPage = 1;
    itemsPerPage = 10;
    isPageDataEmpty = false;
  }

  String couponId = '';
  Future<void> applyCouponFunction({
    required BuildContext context,
    required String tempCouponId,
  }) async {
    try {
      var data = {
        "couponId": tempCouponId,
      };
      List response = await ServerClient.post(EcomEnvironment.applyCoupon, context, data: data, post: true);
      if (response.first >= 200 && response.first < 300) {
        couponId = tempCouponId;
        update(['isLoading']);
        final controller = Get.put(EcomCartController());
        controller.getCartDataFunction(context: context);
      } else {
        toast(context, title: response.last, backgroundColor: AppColor.primaryColor);
      }
    } catch (e) {
      toast(context,
          title: 'Something went wrong please check after some tome', backgroundColor: AppColor.primaryColor);
      isLoading = false;
      debugPrint(e.toString());
      // Handle error
    } finally {
      update(['isLoading']);
    }
  }

  setCouponId() {
    couponId = '';
    update(['isLoading']);
  }
}
