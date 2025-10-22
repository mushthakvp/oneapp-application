import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../const/server_client.dart';
import '../../../const/environment.dart';
import '../model/user_profile_model.dart';

class EcomUserProfileController extends GetxController {
  bool isLoading = false;

  /* Profile Page Data */
  EcomUserProfileModel getProfilePageDataModel = EcomUserProfileModel();

  bool isApiError = false;
  Future<void> getProfileViewData({required BuildContext context}) async {
    isLoading = true;
    isApiError = false;
    update(['isLoading']);
    try {
      List response = await ServerClient.get(
        EcomEnvironment.getProfileHomeData,
        context: context,
      );
      if (response.first >= 200 && response.first < 300) {
        getProfilePageDataModel = EcomUserProfileModel.fromJson(response.last);
      } else {
        isApiError = true;
      }

      isLoading = false;
    } catch (e) {
      isApiError = true;
      isLoading = false;

      update(['isLoading']);
    } finally {
      isLoading = false;
      update(['isLoading']);
    }
  }
}
