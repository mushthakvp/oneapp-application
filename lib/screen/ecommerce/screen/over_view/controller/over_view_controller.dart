import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../const/colors.dart';
import '../../../../../const/common_widgets.dart';
import '../../../../../const/server_client.dart';
import '../../../const/environment.dart';
import '../model/ecom_product_detail_model.dart';
import '../model/ecom_product_review_model.dart';

class EcomOverViewController extends GetxController {
  int tabIndex = 0;

  void changeTabIndex(int index) {
    tabIndex = index;
    update(['tabIndex']);
  }

  bool isLoading = false;
  String productId = '';
  EcomProductDetailModel getProductDetailModel = EcomProductDetailModel();
  ProductDetail productDetail = ProductDetail();

  Future<void> getProductDetailDataFn({required BuildContext context, required String id}) async {
    productId = id;
    isLoading = true;
    update(['isLoading']);
    try {
      List response = await ServerClient.get(
        '${EcomEnvironment.productDetailData}id=$id',
        context: context,
      );
      if (response.first >= 200 && response.first < 300) {
        getProductDetailModel = EcomProductDetailModel.fromJson(response.last);
        productDetail = getProductDetailModel.data ?? ProductDetail();
        if (productDetail.sizes?.isNotEmpty == true) {
          selectedSize = productDetail.sizes?[0];
        }
      }
      isLoading = false;
      update(['isLoading']);
    } catch (e) {
      log("Errorrrrrr: $e");
      isLoading = false;
      update(['isLoading']);
    } finally {
      isLoading = false;
      update(['isLoading']);
    }
  }

  /* Product Size */
  ProductSize? selectedSize;

  void selectSizeFunction(ProductSize size) {
    selectedSize = size;
    update(['isLoading']);
  }

  Future<void> productAddToCartFunction({
    required BuildContext context,
  }) async {
    try {
      final data = {"productId": productId, "sizeId": selectedSize?.id ?? ''};
      List response = await ServerClient.post(EcomEnvironment.productAddToCart, context, data: data, post: true);
      if (response.first >= 200 && response.first < 300) {
        selectedSize?.isAddedCart = selectedSize?.isAddedCart == true ? false : true;
        update(['isLoading']);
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

  Future<void> productWishListActionFunction({required BuildContext context}) async {
    try {
      var data = {
        "productId": productId,
      };
      List response = await ServerClient.post(EcomEnvironment.ecomWishListAction, context, data: data, post: true);
      if (response.first >= 200 && response.first < 300) {
        if (getProductDetailModel.isAddedWishList == true) {
          getProductDetailModel.isAddedWishList = false;
        } else {
          getProductDetailModel.isAddedWishList = true;
        }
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

  /* PRODUCT REVIEW */
  bool isReviewLoading = false;
  EcomProductReviewModel getReviewModel = EcomProductReviewModel();
  List<Review> reviewList = <Review>[];
  bool hasMoreData = true;
  int currentPage = 1;
  int itemsPerPage = 10;
  bool isReviewsEmpty = false;

  Future<void> getProductReviewByProductIdFunction({
    required BuildContext context,
    required String id,
    bool isLoadMore = false,
  }) async {
    if (!isLoadMore) {
      currentPage = 1;
      reviewList.clear();
    }
    if (!hasMoreData) return;
    isReviewLoading = true;
    update(['isReviewLoading']);
    try {
      List response = await ServerClient.get(
        '${EcomEnvironment.getProductReviews}$id&limit=$itemsPerPage&page=$currentPage',
        context: context,
      );
      // &section=6729b6bcad511554f43eff9b&filterStartPrice=100&filterEndPrice=1000&color=Red%2CBlue&size=M%2CL%2CXL&sort=high-to-low&offer=30
      if (response.first >= 200 && response.first < 300) {
        getReviewModel = EcomProductReviewModel.fromJson(response.last);
        reviewList.addAll(getReviewModel.reviews ?? []);
        if (getReviewModel.reviews?.isEmpty == true) {
          isReviewsEmpty = true;
          update(['isReviewLoading']);
        } else {
          isReviewsEmpty = false;
          update(['isReviewLoading']);
        }

        final totalPages = getReviewModel.totalPages ?? 0;
        hasMoreData = currentPage < totalPages;

        if (hasMoreData) {
          currentPage++;
        }
      }
      isReviewLoading = false;
      update(['isReviewLoading']);
    } catch (e) {
      isReviewLoading = false;
      update(['isReviewLoading']);
    } finally {
      isReviewLoading = false;
      update(['isReviewLoading']);
    }
  }

  void clearAllVariables() {
    getReviewModel = EcomProductReviewModel();
    reviewList = <Review>[];
    isReviewLoading = false;
    hasMoreData = true;
    currentPage = 1;
    itemsPerPage = 10;
    isReviewsEmpty = false;
  }
}
