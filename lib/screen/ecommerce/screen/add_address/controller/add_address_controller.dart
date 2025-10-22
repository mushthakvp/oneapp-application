// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../const/common_widgets.dart';
import '../../../../../const/server_client.dart';
import '../../../const/environment.dart';
import '../../saved_address/controller/address_controller.dart';
import '../../saved_address/model/ecom_address_model.dart';

class AddAddressController extends GetxController {
  final formKey = GlobalKey<FormState>();

  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController pinCodeController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  bool isHome = true;
  bool isWork = false;
  void setIsHomeFunction(String title) {
    if (title == 'Home') {
      isHome = !isHome;
      isWork = false;
    } else {
      isWork = !isWork;
      isHome = false;
    }
    update(["isHome"]);
  }

/* Add Address */
  List<Map<String, dynamic>>? selectedDistrictList;

  void setSelectedState({required String state, required List<Map<String, dynamic>> list}) {
    selectedState = state;
    selectedDistrictList = list;
    stateController.text = state;
    cityController.clear();
    update();
  }

  void setSelectedCity({required String city}) {
    selectedCity = city;
    cityController.text = city;
  }

  String? selectedState;
  String? selectedCity;
  bool isAdding = false;
  bool isFromAdd = true;
  addAddressFunction({
    required BuildContext context,
  }) async {
    isAdding = true;
    update(["isAdding"]);
    try {
      var data = isFromAdd
          ? {
              "title": isHome ? "home" : "work",
              "name": nameController.text,
              "phone": phoneController.text,
              "address": addressController.text,
              "city": selectedCity,
              "state": selectedState,
              "pinCode": pinCodeController.text,
            }
          : {
              "id": addressId,
              "title": isHome ? "home" : "work",
              "name": nameController.text,
              "phone": phoneController.text,
              "address": addressController.text,
              "city": selectedCity,
              "state": selectedState,
              "pinCode": pinCodeController.text,
            };
      List response = await ServerClient.post(
        data: data,
        post: true,
        isFromAdd ? EcomEnvironment.addEcomAddress : EcomEnvironment.updateEcomAddress,
        context,
      );
      if (response.first >= 200 && response.first < 300) {
        final controller = Get.put(EcomAddressController());
        controller.getSavedAddressFunction(context: context);
        clearAllVariables();
        Navigator.of(context).pop();
        update();
      } else {
        toast(context, title: response.last, backgroundColor: Colors.red);
        isAdding = false;
        update(["isAdding"]);
      }
    } catch (e) {
      isAdding = false;
      update(["isAdding"]);
      debugPrint(e.toString());
    }
    update();
  }

  void clearAllVariables() {
    nameController = TextEditingController(text: '');
    phoneController = TextEditingController(text: '');
    addressController = TextEditingController(text: '');
    pinCodeController = TextEditingController(text: '');
    cityController = TextEditingController(text: '');
    stateController = TextEditingController(text: '');
    selectedCity = null;
    selectedState = null;
    isFromAdd = true;
  }

  String? validateForm() {
    // Validate name
    if (nameController.text.isEmpty) {
      return 'Please enter name';
    }
    if (nameController.text.length < 2) {
      return 'Name must be at least 2 characters';
    }

    // Validate phone
    if (phoneController.text.isEmpty) {
      return 'Please enter phone number';
    }
    if (phoneController.text.length != 10) {
      return 'Phone number must be 10 digits';
    }
    if (!RegExp(r'^[0-9]+$').hasMatch(phoneController.text)) {
      return 'Please enter valid phone number';
    }

    // Validate address
    if (addressController.text.isEmpty) {
      return 'Please enter address';
    }
    if (addressController.text.length < 5) {
      return 'Address must be at least 5 characters';
    }

    // Validate PIN code
    if (pinCodeController.text.isEmpty) {
      return 'Please enter PIN code';
    }
    if (pinCodeController.text.length != 6) {
      return 'PIN code must be 6 digits';
    }
    if (!RegExp(r'^[0-9]+$').hasMatch(pinCodeController.text)) {
      return 'Please enter valid PIN code';
    }

    // Validate city
    if (cityController.text.isEmpty) {
      return 'Please enter city';
    }
    if (cityController.text.length < 2) {
      return 'City name must be at least 2 characters';
    }

    // Validate state
    if (stateController.text.isEmpty) {
      return 'Please enter state';
    }
    if (stateController.text.length < 2) {
      return 'State name must be at least 2 characters';
    }
    return null;
  }

  void handleSubmit(BuildContext context) {
    String? validationError = validateForm();

    if (validationError != null) {
      toast(context, title: validationError, backgroundColor: Colors.red);
      return;
    }

    addAddressFunction(context: context);
  }

  /* Update Address */

  String addressId = '';
  void setUpdate(ShippingAddress address) {
    addressId = address.id ?? '';
    nameController.text = address.name ?? '';
    phoneController.text = address.phone ?? '';
    addressController.text = address.address ?? '';
    stateController.text = address.state ?? '';
    cityController.text = address.city ?? '';
    pinCodeController.text = address.pinCode ?? '';
    setIsHomeFunction(address.title?.capitalize ?? '');
    isFromAdd = false;
  }

  void setAddAddress() {
    isFromAdd = true;
    update();
  }
}
