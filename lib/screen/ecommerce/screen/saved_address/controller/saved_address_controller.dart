import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../const/server_client.dart';
import '../../../const/environment.dart';
import '../../add_address/model/address_model.dart';

class SavedAddressController extends GetxController {
  AddressModel? addressModel;
  bool isLoading = false;

  void dummySavedAddress() {
    addressModel?.shippingAddress?.add(
      ShippingAddress(),
    );
    addressModel?.shippingAddress?.add(
      ShippingAddress(),
    );
  }

  Future<void> getSavedAddress(BuildContext context) async {
    try {
      dummySavedAddress();
      isLoading = true;
      update(["saved_address"]);
      List response = await ServerClient.get(
        EcomEnvironment.ecomGetAddress,
        context: context,
      );
      if (response.first >= 200 && response.first <= 299) {
        final addressModel = AddressModel.fromJson(response.last);
        this.addressModel = addressModel;
      }
    } catch (e) {
      addressModel = null;
    } finally {
      isLoading = false;
      update(["saved_address"]);
    }
  }
}
