import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../const/server_client.dart';
import '../../../const/environment.dart';
import '../../home/controller/ecom_home_controller.dart';
import '../model/ecom_search_model.dart';
import '../model/ecom_search_product_model.dart';

class EcomSearchController extends GetxController {
  bool isLoading = false;

  bool isSearched = false;
  TextEditingController searchController = TextEditingController();
  void checkIsClear() {
    if (searchController.text.trim().isEmpty) {
      isSearched = false;
      update(['isSearched']);
    }
  }

  void checkingSearch({required BuildContext context, String? value}) {
    if (value != null) {
      searchController.text = value;
    }
    if (searchController.text.length < 4) {
      isSearched = false;
      update(['isSearched']);
      return;
    }
    if (searchController.text.trim().isNotEmpty) {
      isSearched = true;
      clearAllSearchVariables();
      getSearchProductData(context: context);
      update(['isSearched']);
    } else {
      isSearched = false;
      update(['isSearched']);
    }
  }

  /* Search Page Data*/
  EcomSearchModel getSearchPageDataModel = EcomSearchModel();
  List<RecentSearch> recentSearch = [];
  List<Section> sections = [];
  List<Recommended> recommended = [];
  bool isApiError = false;

  Future<void> getSearchViewData({required BuildContext context}) async {
    isLoading = true;
    isApiError = false;
    update(['isLoading']);
    try {
      List response = await ServerClient.get(
        EcomEnvironment.getSearchHomeData,
        context: context,
      );
      if (response.first >= 200 && response.first < 300) {
        getSearchPageDataModel = EcomSearchModel.fromJson(response.last);
        recentSearch.addAll(getSearchPageDataModel.recentSearch ?? []);
        update(['recentSearch', 'isLoading']);
        sections.addAll(getSearchPageDataModel.sections ?? []);
        recommended.addAll(getSearchPageDataModel.recommended ?? []);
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

  void clearVariables({bool? isFromFunction}) {
    getSearchPageDataModel = EcomSearchModel();
    recentSearch = [];
    sections = [];
    recommended = [];
    if (isFromFunction == null || isFromFunction == false) {
      searchController = TextEditingController();
      isLoading = false;
      isSearched = false;
    }
  }

  EcomSearchProductModel getSearchProductModel = EcomSearchProductModel();
  List<EcomProduct> searchProductList = <EcomProduct>[];
  bool isSearchLoading = false;
  bool hasMoreData = true;
  int currentPage = 1;
  int itemsPerPage = 10;
  bool isSearchPageDataEmpty = false;

  Future<void> getSearchProductData({
    required BuildContext context,
    bool isLoadMore = false,
  }) async {
    if (!isLoadMore) {
      currentPage = 1;
      searchProductList.clear();
    }
    if (!hasMoreData) return;
    isSearchLoading = true;
    isApiError = false;
    update(['isSearchLoading']);

    final controller = Get.find<EcomHomeController>();
    double? lat = controller.userLat.value;
    double? long = controller.userLng.value;
    try {
      List response = await ServerClient.get(
        '${EcomEnvironment.getProductData}?page=$currentPage&limit=$itemsPerPage&userLat=$lat&userLng=$long&search=${searchController.text}',
        context: context,
      );
      if (response.first >= 200 && response.first < 300) {
        getSearchProductModel = EcomSearchProductModel.fromJson(response.last);
        searchProductList.addAll(getSearchProductModel.products ?? []);
        final totalPages = getSearchProductModel.totalPages ?? 0;
        hasMoreData = currentPage < totalPages;
        if (hasMoreData) {
          currentPage++;
        }
      }
      isSearchLoading = false;
      clearVariables(isFromFunction: true);
      getSearchViewData(context: context);
      update(['isSearchLoading']);
    } catch (e) {
      isSearchLoading = false;
      isApiError = true;
      update(['isSearchLoading']);
    } finally {
      isSearchLoading = false;
      update(['isSearchLoading']);
    }
  }

  void clearAllSearchVariables() {
    getSearchProductModel = EcomSearchProductModel();
    searchProductList = <EcomProduct>[];
    isSearchLoading = false;
    hasMoreData = true;
    currentPage = 1;
    itemsPerPage = 10;
    isSearchPageDataEmpty = false;
  }
}
