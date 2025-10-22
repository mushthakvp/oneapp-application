import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../const/colors.dart';
import '../../../../../const/server_client.dart';
import '../../../const/svg_images.dart';
import '../model/order_tracking_model.dart';

class OrderTrackingController extends GetxController {
  List<OrderStatus> orderStatus = [
    OrderStatus(
      color: AppColor.orange,
      icon: SvgCodes.orderConfirm,
    ),
    OrderStatus(
      color: AppColor.blue,
      icon: SvgCodes.orderPacked,
    ),
    OrderStatus(
      color: AppColor.primaryColor,
      icon: SvgCodes.orderShipped,
    ),
    OrderStatus(
      color: AppColor.yellow,
      icon: SvgCodes.orderOutForDelivery,
    ),
    OrderStatus(
      color: AppColor.green,
      icon: SvgCodes.orderDelivered,
    ),
  ];

  bool isLoading = false;
  EcomOrderTrackingStatusModel getTrckingStatusModel = EcomOrderTrackingStatusModel();

  Future<void> getOrderStatusByOrderId({required BuildContext context, required String id}) async {
    isLoading = true;
    update(['isLoading']);
    try {
      List response = await ServerClient.get(
        "https://api.nexismarket.owpmf.tech/user/get-shipping-status?orderId=$id",
        context: context,
      );
      if (response.first >= 200 && response.first < 300) {
        getTrckingStatusModel = EcomOrderTrackingStatusModel.fromJson(response.last);

        update(['isLoading']);
      } else {}
      isLoading = false;
    } catch (e) {
      isLoading = false;
      update(['isLoading']);
    } finally {
      isLoading = false;
      update(['isLoading']);
    }
  }
}

class OrderStatus {
  final Color color;

  final String icon;

  OrderStatus({
    required this.color,
    required this.icon,
  });
}
