import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/common_widgets.dart';
import '../../../../../const/server_client.dart';
import '../../../const/environment.dart';
import '../model/ecom_wishlist_model.dart';

class EcomWishListController extends GetxController {
  EcomWishlistModel getEcomWishlistModel = EcomWishlistModel();
  List<WishList> ecomProductWishList = <WishList>[];
  bool isLoading = false;
  bool hasMoreData = true;
  int currentPage = 1;
  int itemsPerPage = 10;
  bool isSearchPageDataEmpty = false;

  Future<void> getWishlistProductData({
    required BuildContext context,
    bool isLoadMore = false,
  }) async {
    if (!isLoadMore) {
      currentPage = 1;
      ecomProductWishList.clear();
    }
    if (!hasMoreData) return;
    isLoading = true;
    update(['isLoading']);
    try {
      List response = await ServerClient.get(
        '${EcomEnvironment.getEcomWishList}?page=$currentPage&limit=$itemsPerPage',
        context: context,
      );
      if (response.first >= 200 && response.first < 300) {
        getEcomWishlistModel = EcomWishlistModel.fromJson(response.last);
        ecomProductWishList.addAll(getEcomWishlistModel.wishList ?? []);
        final totalPages = getEcomWishlistModel.totalPages ?? 0;
        hasMoreData = currentPage < totalPages;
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
    getEcomWishlistModel = EcomWishlistModel();
    ecomProductWishList = <WishList>[];
    isLoading = false;
    hasMoreData = true;
    currentPage = 1;
    itemsPerPage = 10;
    isSearchPageDataEmpty = false;
  }

  Future<void> productWishListActionFunction({
    required BuildContext context,
    required String productId,
    required int index,
  }) async {
    try {
      var data = {
        "productId": productId,
      };
      List response = await ServerClient.post(EcomEnvironment.ecomWishListAction, context, data: data, post: true);
      log(response.last.toString());
      if (response.first >= 200 && response.first < 300) {
        ecomProductWishList.removeAt(index);
      } else {
        toast(context, title: response.last, backgroundColor: AppColor.primaryColor);
      }
    } catch (e) {
      toast(context,
          title: 'Something went wrong please check after some tome', backgroundColor: AppColor.primaryColor);
      isLoading = false;
      debugPrint(e.toString());
      // Handle error
    } finally {
      update(['isLoading']);
    }
  }
}
