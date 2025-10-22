import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../const/colors.dart';
import '../../../../../const/server_client.dart';
import '../../../const/environment.dart';
import '../model/order_history_model.dart';

class OrderHistoryController extends GetxController {
  List<String> orderStatus = [
    "Order Placed",
    "Delivered",
    "Cancelled",
    "Shipped",
    "Packed",
    "Returned",
    "Out for Delivery",
  ];

  Color orderStatusColor({required String status}) {
    switch (status.toLowerCase()) {
      case "order placed":
        return AppColor.black;
      case "delivered":
        return AppColor.green;
      case "cancelled":
        return AppColor.primaryColor;
      case "shipped":
        return AppColor.orange;
      case "packed":
        return AppColor.orange;
      case "returned":
        return AppColor.primaryColor;
      case "out for delivery":
        return AppColor.orange;
      default:
        return AppColor.black;
    }
  }

  bool isLoading = false;
  EcomOrderHistoryModel getOrderModel = EcomOrderHistoryModel();
  List<Order> orderList = <Order>[];
  bool hasMoreData = true;
  int currentPage = 1;
  int itemsPerPage = 10;
  bool isPageDataEmpty = false;
  String yearFilter = '';
  Future<void> getOrderHistory({
    required BuildContext context,
    bool isLoadMore = false,
  }) async {
    if (!isLoadMore) {
      currentPage = 1;
      orderList.clear();
    }
    if (!hasMoreData) return;
    isLoading = true;
    update(['isLoading']);
    try {
      List response = await ServerClient.get(
        '${EcomEnvironment.getOrderHistoryData}?page=$currentPage&limit=$itemsPerPage&year=$yearFilter',
        context: context,
      );
      if (response.first >= 200 && response.first < 300) {
        getOrderModel = EcomOrderHistoryModel.fromJson(response.last);
        orderList.addAll(getOrderModel.orders ?? []);
        final totalPages = getOrderModel.pagination?.totalPages ?? 0;
        hasMoreData = currentPage < totalPages;

        if (getOrderModel.orders?.isEmpty == true) {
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
    getOrderModel = EcomOrderHistoryModel();
    orderList = <Order>[];
    isLoading = false;
    hasMoreData = true;
    currentPage = 1;
    itemsPerPage = 10;
    isPageDataEmpty = false;
    yearFilter = '';
  }

  setYearFilter(String year, BuildContext context) {
    yearFilter = year;
    hasMoreData = true;
    getOrderHistory(context: context);
  }
}
