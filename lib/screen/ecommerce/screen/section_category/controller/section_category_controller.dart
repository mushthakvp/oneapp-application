import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../const/server_client.dart';
import '../../../const/environment.dart';
import '../../categories/model/get_product_model.dart';
import '../../home/controller/ecom_home_controller.dart';

class SectionCategoryController extends GetxController {
  ProductCategory? getCategoryModel;
  bool isCategoryLoading = false;

  Future<void> getCategoryBySection({
    String? sectionId,
    required BuildContext context,
  }) async {
    try {
      isCategoryLoading = true;
      update(["isCategoryLoading"]);
      final controller = Get.find<EcomHomeController>();
      double? lat = controller.userLat.value;
      double? long = controller.userLng.value;
      List response = await ServerClient.get(
        "${EcomEnvironment.getCategoryBySection}?sectionId=$sectionId&limit=1000&page=1&userLat=$lat&userLng=$long",
        context: context,
      );
      getCategoryModel = null;
      if (response.first >= 200 && response.first <= 299) {
        ProductCategory getCategoryModel = ProductCategory.fromJson(
          response.last,
        );
        this.getCategoryModel = getCategoryModel;
      }
    } catch (e) {
      getCategoryModel = null;
    } finally {
      isCategoryLoading = false;
      update(["isCategoryLoading"]);
    }
  }
}
