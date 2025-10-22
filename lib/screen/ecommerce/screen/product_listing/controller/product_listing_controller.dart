import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oneapp/screen/ecommerce/screen/home/controller/ecom_home_controller.dart';

import '../../../../../const/server_client.dart';
import '../../../const/environment.dart';
import '../../filter_page/model/filter_page_model.dart';
import '../../search/model/ecom_search_product_model.dart';

class EcomProductListingController extends GetxController {
  // Use reactive variables for better performance
  final RxBool isLoading = false.obs;

  void clearAllParams() {
    brandId.value = '';
    sectionId.value = '';
    categoryId.value = '';
    subCategoryId.value = '';
  }

  /* BRAND */
  final RxString brandId = ''.obs;
  void setBrand(String brand, BuildContext context) {
    brandId.value = brand;
    clearAllVariables();
    getProductDataByBrand(context: context);
  }

  /* SECTION */
  final RxString sectionId = ''.obs;
  void setSection(String section, BuildContext context) {
    sectionId.value = section;
    clearAllVariables();
    getProductDataByBrand(context: context);
  }

  /* CATEGORY */
  final RxString categoryId = ''.obs;
  void setCategory(String category, BuildContext context) {
    categoryId.value = category;
    clearAllVariables();
    getProductDataByBrand(context: context);
  }

  /* SUB CATEGORY */
  final RxString subCategoryId = ''.obs;
  void setSubCategory(String subCategory, BuildContext context) {
    subCategoryId.value = subCategory;
    clearAllVariables();
    getProductDataByBrand(context: context);
  }

  final Rx<EcomSearchProductModel> getProductModel =
      EcomSearchProductModel().obs;
  final RxList<EcomProduct> productList = <EcomProduct>[].obs;
  final RxBool hasMoreData = true.obs;
  final RxInt currentPage = 1.obs;
  final RxInt itemsPerPage = 10.obs;
  final RxBool isPageDataEmpty = false.obs;

  Future<void> getProductDataByBrand({
    required BuildContext context,
    bool isLoadMore = false,
  }) async {
    if (!isLoadMore) {
      currentPage.value = 1;
      hasMoreData.value = true;
      productList.clear();
    }
    if (!hasMoreData.value) return;
    isLoading.value = true;

    String colorParam = '';
    if (colorsIndex.isNotEmpty) {
      colorParam = Uri.encodeComponent(colorsIndex.join(','));
    }

    String brandParam = '';
    if (brandsIndex.isNotEmpty) {
      brandParam = Uri.encodeComponent(brandsIndex.join(','));
    }
    String sizesParam = '';
    if (sizesIndex.isNotEmpty) {
      sizesParam = Uri.encodeComponent(sizesIndex.join(','));
    }
    String offersParam = '';
    if (offersIndex.isNotEmpty) {
      offersParam = Uri.encodeComponent(offersIndex.join(','));
    }
    final controller = Get.find<EcomHomeController>();
    double lat = controller.userLat.value;
    double lng = controller.userLng.value;
    try {
      List response = await ServerClient.get(
        '${EcomEnvironment.getProductData}?page=${currentPage.value}&limit=${itemsPerPage.value}&userLat=$lat&userLng=$lng&category=${categoryId.value}&subCategory=${subCategoryId.value}&brand=$brandParam&section=${sectionId.value}&filterStartPrice=${minPriceController.text}&filterEndPrice=${maxPriceController.text}&color=$colorParam&size=$sizesParam&offer=$offersParam&sort=$selectedSortOption',
        context: context,
      );
      // &section=6729b6bcad511554f43eff9b&filterStartPrice=100&filterEndPrice=1000&color=Red%2CBlue&size=M%2CL%2CXL&sort=high-to-low&offer=30
      if (response.first >= 200 && response.first < 300) {
        getProductModel.value = EcomSearchProductModel.fromJson(response.last);
        productList.addAll(getProductModel.value.products ?? []);
        final totalPages = getProductModel.value.totalPages ?? 0;
        hasMoreData.value = currentPage.value < totalPages;

        if (getProductModel.value.products?.isEmpty == true) {
          isPageDataEmpty.value = true;
        } else {
          isPageDataEmpty.value = false;
        }

        if (hasMoreData.value) {
          currentPage.value++;
        }
      }
    } catch (e) {
      log('Product listing error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void clearAllVariables() {
    getProductModel.value = EcomSearchProductModel();
    productList.clear();
    isLoading.value = false;
    hasMoreData.value = true;
    currentPage.value = 1;
    itemsPerPage.value = 10;
    isPageDataEmpty.value = false;
    selectedSortOption = 'high-to-low';
    tempSelectedSortOption = 'Price - High-to-low';
  }

  String selectedSortOption = 'High-to-low';
  String tempSelectedSortOption = 'Price - High-to-low';
  setSelectedSortOptionFunction(String title, BuildContext context) {
    tempSelectedSortOption = title;
    log(title);
    selectedSortOption = title.replaceAll('Price - ', '').toLowerCase();
    log(selectedSortOption);
    if (selectedSortOption == "low to high") {
      selectedSortOption = "low-to-high";
    } else if (selectedSortOption == "high to low") {
      selectedSortOption = "high-to-low";
    }

    hasMoreData.value = true;
    currentPage.value = 1;
    itemsPerPage.value = 10;
    isPageDataEmpty.value = false;
    isLoading.value = true;
    getProductDataByBrand(context: context);
  }

  /* FILTER SECTION */

  int filterTittleIndex = 0;
  void changeIndex(int index) {
    filterTittleIndex = index;
    update(["filterTittle"]);
  }

  // Price  Filter

  final minPriceController = TextEditingController();
  final maxPriceController = TextEditingController();

  RangeValues values = const RangeValues(10.0, 499999.0);

  void changeValues(RangeValues newValues) {
    values = newValues;
    minPriceController.text = values.start.toInt().toString();
    maxPriceController.text = values.end.toInt().toString();
    update(["rangeSlider", "filterTittle"]);
  }

  // Brand Filter

  final brandSearchController = TextEditingController();

  List<String> brandsIndex = [];

  void selectAndUnselectBrand(String name) {
    if (brandsIndex.contains(name)) {
      brandsIndex.remove(name);
    } else {
      brandsIndex.add(name);
    }
    update(["brandFilter", "filterTittle"]);
  }

  // Size Filter

  List<String> sizesIndex = [];

  void selectAndUnselectSize(String size) {
    if (sizesIndex.contains(size)) {
      sizesIndex.remove(size);
    } else {
      sizesIndex.add(size);
    }
    update(["sizeFilter", "filterTittle"]);
  }

  List<String> colorsIndex = [];

  void selectAndUnselectColor(String colorName) {
    if (colorsIndex.contains(colorName)) {
      colorsIndex.remove(colorName);
    } else {
      colorsIndex.add(colorName);
    }
    update(["colorFilter", "filterTittle"]);
  }

  Color hexToColor(String hexColor) {
    hexColor = hexColor.replaceFirst('#', '');
    return Color(int.parse('0xFF$hexColor'));
  }

  // Offer Filter

  List<String> offers = ["10", "20", "30", "40", "50", "60", "70", "80"];

  List<String> offersIndex = [];

  void selectAndUnselectOffer(String offers) {
    if (offersIndex.contains(offers)) {
      offersIndex.remove(offers);
    } else {
      offersIndex.add(offers);
    }
    update(["offerFilter", "filterTittle"]);
  }

  void clearFilter(BuildContext context) {
    minPriceController.clear();
    maxPriceController.clear();
    values = const RangeValues(10.0, 499999.0);
    brandsIndex.clear();
    brandSearchController.clear();
    sizesIndex.clear();
    colorsIndex.clear();
    offersIndex.clear();
    update([
      "rangeSlider",
      "brandFilter",
      "sizeFilter",
      "filterTittle",
      "colorFilter",
      "offerFilter",
    ]);

    getProductDataByBrand(context: context);
  }

  /* Filter Page Data*/
  EcomFilterPageModel getFilterPageDataModel = EcomFilterPageModel();
  List<Brand> brandList = [];
  List<String> sizesList = [];
  List<FilterColor> colorsList = [];
  bool isFilterLoading = false;

  Future<void> getFilterViewData({
    required BuildContext context,
    String? brandId,
    String? sectionId,
  }) async {
    isFilterLoading = true;
    update(['isFilterLoading']);
    try {
      List response = await ServerClient.get(
        "${EcomEnvironment.getFilterPageData}section=${sectionId ?? ''}&brand=${brandId ?? ''}",
        context: context,
      );
      if (response.first >= 200 && response.first < 300) {
        getFilterPageDataModel = EcomFilterPageModel.fromJson(response.last);
        brandList.addAll(getFilterPageDataModel.brands ?? []);
        sizesList.addAll(getFilterPageDataModel.sizes ?? []);
        colorsList.addAll(getFilterPageDataModel.colors ?? []);
      } else {}

      isFilterLoading = false;
    } catch (e) {
      isFilterLoading = false;
      update(['isFilterLoading']);
    } finally {
      isFilterLoading = false;
      update(['isFilterLoading']);
    }
  }

  Future<void> getProductTotalFilter({
    required BuildContext context,
    bool isLoadMore = false,
  }) async {
    if (!isLoadMore) {
      currentPage.value = 1;
      productList.clear();
    }
    if (!hasMoreData.value) return;
    isLoading.value = true;
    update(['isLoading']);

    String colorParam = '';
    if (colorParam.isNotEmpty) {
      colorParam = Uri.encodeComponent(colorsIndex.join(','));
    }

    if (brandsIndex.isNotEmpty) {
      brandId.value = Uri.encodeComponent(brandsIndex.join(','));
    }
    String sizesParam = '';
    if (sizesIndex.isNotEmpty) {
      sizesParam = Uri.encodeComponent(sizesIndex.join(','));
    }
    String offersParam = '';
    if (offersIndex.isNotEmpty) {
      offersParam = Uri.encodeComponent(offersIndex.join(','));
    }
    try {
      List response = await ServerClient.get(
        '${EcomEnvironment.filterProductData}?page=$currentPage&limit=$itemsPerPage&category=$categoryId&subCategory=$subCategoryId&brand=$brandId&section=$sectionId&filterStartPrice=${minPriceController.text}&filterEndPrice=${maxPriceController.text}&color=$colorParam&size=$sizesParam&offer=$offersParam&sort=$selectedSortOption',
        context: context,
      );
      if (response.first >= 200 && response.first < 300) {}
    } finally {}
  }

  verifyFilter(BuildContext context) {
    if (minPriceController.text.isEmpty &&
        maxPriceController.text.isEmpty &&
        brandsIndex.isEmpty &&
        sizesIndex.isEmpty &&
        colorsIndex.isEmpty &&
        offersIndex.isEmpty) {
    } else {
      Navigator.pop(context);
      getProductTotalFilter(context: context);

      getProductDataByBrand(context: context);
    }
  }

  clearAllFilter() {
    getFilterPageDataModel = EcomFilterPageModel();
    brandList = [];
    sizesList = [];
    colorsList = [];
    isFilterLoading = false;
  }
}
