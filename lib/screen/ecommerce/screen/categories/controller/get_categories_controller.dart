// ignore_for_file: use_build_context_synchronously

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../const/app_pref.dart';
import '../../../../../const/server_client.dart';
import '../../../const/environment.dart';
import '../../home/controller/ecom_home_controller.dart';
import '../../home/model/ecom_home_data_model.dart';
import '../model/get_product_model.dart';
import '../model/get_section_model.dart';
import '../model/sub_category_model.dart';

class GetCategoriesController extends GetxController {
  bool isLoading = false;

  GetSectionModel? getSectionModel;

  void addMoreSectionData() {
    getSectionModel?.sections?.add(
      Section(
        name: "Tomato",
        image:
            "https://upload.wikimedia.org/wikipedia/commons/thumb/8/89/Tomato_je.jpg/440px-Tomato_je.jpg",
      ),
    );
    getSectionModel?.sections?.add(
      Section(
        name: "Water Melon",
        image:
            "https://nativeindianorganics.com/wp-content/uploads/2023/02/watermelon-long-seeds.jpg",
      ),
    );
  }

  Future<void> getSections(BuildContext context) async {
    try {
      addMoreSectionData();
      isLoading = true;
      isCategoryLoading = true;
      isSubCategoryLoading = true;
      update(["isSectionLoading", "isCategoryLoading", "isSubCategoryLoading"]);
      final controller = Get.find<EcomHomeController>();
      double? lat = controller.userLat.value;
      double? long = controller.userLng.value;
      List response = await ServerClient.get(
        "${EcomEnvironment.getSections}?limit=1000&page=1&userLat=$lat&userLng=$long",
        context: context,
      );
      log("response: $response token ${AppPref.userToken}");
      if (response.first >= 200 && response.first <= 299) {
        GetSectionModel getSectionModel = GetSectionModel.fromJson(
          response.last,
        );
        this.getSectionModel = getSectionModel;
        await getCategoryBySection(
          sectionId: getSectionModel.sections?[0].id ?? "",
          context: context,
        );
      }
    } catch (e) {
      getSectionModel = null;
    } finally {
      isLoading = false;
      update(["isSectionLoading"]);
    }
  }

  int sectionTapIndex = 0;

  void onSectionTap(int index, BuildContext context) {
    sectionTapIndex = index;
    getCategoryBySection(
      sectionId: getSectionModel?.sections?[index].id ?? "",
      context: context,
    );
    update(["isSectionLoading"]);
  }

  /* Category */

  void addDummyCategoryData() {
    getCategoryModel?.categories?.add(
      Category(
        name: "Tomato",
        image:
            "https://upload.wikimedia.org/wikipedia/commons/thumb/8/89/Tomato_je.jpg/440px-Tomato_je.jpg",
      ),
    );
    getCategoryModel?.categories?.add(
      Category(
        name: "Tomato",
        image:
            "https://upload.wikimedia.org/wikipedia/commons/thumb/8/89/Tomato_je.jpg/440px-Tomato_je.jpg",
      ),
    );
    getCategoryModel?.categories?.add(
      Category(
        name: "Tomato",
        image:
            "https://upload.wikimedia.org/wikipedia/commons/thumb/8/89/Tomato_je.jpg/440px-Tomato_je.jpg",
      ),
    );
  }

  ProductCategory? getCategoryModel;
  bool isCategoryLoading = false;

  Future<void> getCategoryBySection({
    String? sectionId,
    required BuildContext context,
  }) async {
    try {
      addDummyCategoryData();
      isCategoryLoading = true;
      isSubCategoryLoading = true;
      update(["isCategoryLoading"]);
      sectionId ?? "";
      filterSectionId = sectionId ?? '';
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
        clearAllVariables();
        if (getCategoryModel.categories?.isNotEmpty == true) {
          selectedCategoryName = getCategoryModel.categories?[0].name ?? '';
          getSubCategoryByCategory(
            context: context,
            id: getCategoryModel.categories?[0].id ?? '',
          );
        }
      }
    } catch (e) {
      getCategoryModel = null;
    } finally {
      isCategoryLoading = false;
      update(["isCategoryLoading"]);
    }
  }
  /* Sub Category */

  void setSelectedCategoryNameFn(String name) {
    selectedCategoryName = name;

    update(['isSubCategoryLoading']);
  }

  String selectedCategoryName = '';
  EcomSubCategoryModel getSubCategoryModel = EcomSubCategoryModel();
  List<SubCategory> subCategoryList = <SubCategory>[];
  bool hasMoreData = true;
  int currentPage = 1;
  int itemsPerPage = 10;
  bool isPageDataEmpty = false;
  bool isSubCategoryLoading = false;
  Future<void> getSubCategoryByCategory({
    required BuildContext context,
    required String id,
    bool isLoadMore = false,
  }) async {
    if (!isLoadMore) {
      currentPage = 1;
      subCategoryList.clear();
      hasMoreData = true;
      isPageDataEmpty = false;
      update(['isSubCategoryLoading']);
    }
    if (!hasMoreData) return;
    isSubCategoryLoading = true;
    update(['isSubCategoryLoading']);
    filterCategoryId = id;

    final controller = Get.find<EcomHomeController>();
    double? lat = controller.userLat.value;
    double? long = controller.userLng.value;
    try {
      List response = await ServerClient.get(
        '${EcomEnvironment.getSubCategoryByCategory}$id&page=$currentPage&limit=$itemsPerPage&userLat=$lat&userLng=$long',
        context: context,
      );
      if (response.first >= 200 && response.first < 300) {
        getSubCategoryModel = EcomSubCategoryModel.fromJson(response.last);
        subCategoryList.addAll(getSubCategoryModel.subCategories ?? []);
        if (getSubCategoryModel.subCategories?.isEmpty == true) {
          isPageDataEmpty = true;
          update(['isSubCategoryLoading']);
        } else {
          isPageDataEmpty = false;
          update(['isSubCategoryLoading']);
        }
        final totalPages = getSubCategoryModel.totalPage ?? 0;
        hasMoreData = currentPage < totalPages;
        if (hasMoreData) {
          currentPage++;
        }
      }
      isSubCategoryLoading = false;
      update(['isSubCategoryLoading']);
    } catch (e) {
      isSubCategoryLoading = false;
      update(['isSubCategoryLoading']);
    } finally {
      isSubCategoryLoading = false;
      update(['isSubCategoryLoading']);
    }
  }

  void clearAllVariables() {
    getSubCategoryModel = EcomSubCategoryModel();
    subCategoryList = <SubCategory>[];
    isSubCategoryLoading = false;
    hasMoreData = true;
    currentPage = 1;
    itemsPerPage = 10;
    isPageDataEmpty = false;
    update(['isSubCategoryLoading']);
  }

  // filter Section

  String filterSectionId = '';
  String filterSubCategoryId = '';
  String filterCategoryId = '';
}
