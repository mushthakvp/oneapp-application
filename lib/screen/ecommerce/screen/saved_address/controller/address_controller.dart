import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/instance_manager.dart';

import '../../../../../const/colors.dart';
import '../../../../../const/common_widgets.dart';
import '../../../../../const/server_client.dart';
import '../../../const/environment.dart';
import '../../checkout/controller/checkout_controller.dart';
import '../model/ecom_address_model.dart';

class EcomAddressController extends GetxController {
  bool isLoading = false;

  EcomAddressModel getAddressData = EcomAddressModel();
  List<ShippingAddress> shippingAddressList = <ShippingAddress>[];
  bool hasMoreData = true;
  int currentPage = 1;
  int itemsPerPage = 10;
  bool isPageDataEmpty = false;

  Future<void> getSavedAddressFunction({
    required BuildContext context,
    bool isLoadMore = false,
  }) async {
    if (!isLoadMore) {
      currentPage = 1;
      shippingAddressList.clear();
    }
    isLoading = true;
    update(['isLoading']);
    try {
      List response = await ServerClient.get(
        '${EcomEnvironment.ecomGetAddress}?page=$currentPage&limit=$itemsPerPage',
        context: context,
      );
      if (response.first >= 200 && response.first < 300) {
        getAddressData = EcomAddressModel.fromJson(response.last);
        shippingAddressList.addAll(getAddressData.shippingAddress ?? []);
        final totalPages = getAddressData.totalPage ?? 0;
        hasMoreData = currentPage < totalPages;
        if (hasMoreData) {
          currentPage++;
        }
      }
      if (getAddressData.shippingAddress?.isNotEmpty == true) {
        final controller = Get.put(CheckoutController());
        controller.setAddressId(getAddressData.shippingAddress?[0].id ?? '');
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
    getAddressData = EcomAddressModel();
    shippingAddressList = <ShippingAddress>[];
    isLoading = false;
    hasMoreData = true;
    currentPage = 1;
    itemsPerPage = 10;
    isPageDataEmpty = false;
  }

  Future<void> addressDeleteFunction({
    required BuildContext context,
    required String addressId,
    required int index,
  }) async {
    try {
      var data = {"id": addressId};
      List response = await ServerClient.post(EcomEnvironment.deleteEcomAddress, context, data: data, post: true);
      if (response.first >= 200 && response.first < 300) {
        shippingAddressList.removeAt(index);
      } else {
        toast(context, title: response.last, backgroundColor: AppColor.primaryColor);
      }
    } catch (e) {
      toast(context,
          title: 'Something went wrong please check after some tome', backgroundColor: AppColor.primaryColor);
      isLoading = false;
    } finally {
      update(['isLoading']);
    }
  }
}
