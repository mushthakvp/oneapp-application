// ignore_for_file: use_build_context_synchronously

import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:micons/micons.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/common_widgets.dart';
import '../../../../../const/server_client.dart';
import '../../../const/environment.dart';
import '../model/order_history_details_model.dart';

class OrderHistoryDetailController extends GetxController {
  final reviewController = TextEditingController();

  List<String> cancelOrderReason = [
    "Found a Better Price Elsewhere",
    "Ordered by Mistake",
    "Delivery Time is Too Long",
    "Product is Damaged",
    "Product is Defective",
    "Product is Not as Described",
    "Change of Mind",
    "Other",
  ];

  String? selectedCancelOrderReason;

  void onCancelOrderReasonChange(String? value) {
    selectedCancelOrderReason = value;
  }

  String orderId = '';

  num total = 0;

  bool isLoading = false;
  EcomOrderDetailModel getOrderDetailsModel = EcomOrderDetailModel();

  Future<void> getOrderDeailsByOrderId({required BuildContext context, required String id}) async {
    orderId = id;
    log("{orderId} = $orderId");
    isLoading = true;
    update(['isLoading']);
    try {
      List response = await ServerClient.get(
        EcomEnvironment.getOrderDetails + id,
        context: context,
      );
      log(response.last.toString());
      if (response.first >= 200 && response.first < 300) {
        getOrderDetailsModel = EcomOrderDetailModel.fromJson(response.last);
        var subTotal = getOrderDetailsModel.order?.offerPrice ?? 0;
        log("{orderId}11 = $subTotal");
        var tax = getOrderDetailsModel.order?.tax ?? 0;
        var discount = getOrderDetailsModel.order?.discount ?? 0;
        var coupon = getOrderDetailsModel.order?.couponDiscount ?? 0;
        total = ((subTotal + tax) - discount) - coupon;
        log("{orderId}1 = $total");
        clearReviewControllers();
        update(['isLoading']);
      }
      isLoading = false;
    } catch (e) {
      log("{orderId} 2 = $e");
      isLoading = false;
      update(['isLoading']);
    } finally {
      isLoading = false;
      update(['isLoading']);
    }
  }

  double rating = 4;
  void changeRating(double star) {
    rating = star;
  }

  bool isAddingReview = false;
  Future<void> reviewAddOrderFunction({required BuildContext context}) async {
    var data = {"orderId": orderId, "rating": rating, "review": reviewController.text, "images": reviewImages};
    isAddingReview = true;
    update(['isAddingReview']);
    try {
      List response = await ServerClient.post(EcomEnvironment.addReview, context, data: data, post: true);
      if (response.first >= 200 && response.first < 300) {
        clearReviewControllers();
        toast(context, title: 'Order rated succesfully', backgroundColor: AppColor.green);
      } else {
        toast(context, title: response.last, backgroundColor: AppColor.primaryColor);
      }
      isAddingReview = false;
      update(['isAddingReview']);
    } catch (e) {
      toast(context,
          title: 'Something went wrong please check after some tome', backgroundColor: AppColor.primaryColor);
      isLoading = false;
      debugPrint(e.toString());
      // Handle error
    } finally {
      isAddingReview = false;
      update(['isAddingReview']);
    }
  }

  verifyReviewingFunction({
    required BuildContext context,
  }) {
    if (reviewController.text.isEmpty || rating == 0) {
      return;
    }
    reviewAddOrderFunction(context: context);
  }

  /* Image Section */
  List<String> reviewImages = [];
  List<String> uploadedImageUrls = []; // List to store all uploaded image URLs
  Map<String, File> files = {};
  Map<String, String> uploadedUrls = {};
  bool isLoadingImage = false;

  // Image Picker from Gallery
  Future<List<File>?> pickImagesFromGallery() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: true, // Enable multiple selection
        type: FileType.custom,
        allowedExtensions: ['jpg', 'jpeg', 'png'], // Image extensions
      );

      if (result == null) return null;

      // Convert picked files to File list
      List<File> imageFiles = result.files.map((file) => File(file.path!)).toList();

      return imageFiles;
    } catch (e) {
      return null;
    } finally {
      update(["isLoading"]);
    }
  }

  // Image Upload Function
  Future<void> uploadMultipleImages({
    required BuildContext context,
    // required int index,
  }) async {
    try {
      List<File>? selectedImages = await pickImagesFromGallery();
      if (selectedImages == null || selectedImages.isEmpty) return;
      isLoadingImage = true;
      update(["isAddingReview"]);

      // Prepare files map with unique keys
      selectedImages.asMap().forEach((i, file) {
        files['image_$i'] = file;
      });

      // Upload files
      MIconsUploader.uploadFiles(
        files: files,
        apiKey: "517537169588441",
        folder: "onefreezone",
      ).listen(
        (progress) {
          if (progress.url != null) {
            uploadedUrls[progress.fileKey] = progress.url!;
          }
          if (progress.urls != null) {
            uploadedUrls = progress.urls!;
          }
        },
        onDone: () {
          // Clear previous URLs
          uploadedImageUrls.clear();

          // Add all uploaded URLs to the list
          uploadedUrls.forEach((key, url) {
            uploadedImageUrls.add(url);
            reviewImages.addAll(uploadedImageUrls);
            update(["isAddingReview"]);
          });

          // If you still need to set specific URL for signed document
          if (uploadedImageUrls.isNotEmpty) {
            // signedByControllers[index].document = uploadedImageUrls.first;
          }

          isLoadingImage = false;
          update(["isAddingReview"]);

          // Show success message
          // ScaffoldMessenger.of(context).showSnackBar(
          //   const SnackBar(
          //     content: Text('Images uploaded successfully!'),
          //     backgroundColor: Colors.green,
          //   ),
          // );
        },
        onError: (error) {
          toast(context, title: 'Error uploading images: $error', backgroundColor: AppColor.primaryColor);
          isLoadingImage = false;
          update(["isAddingReview"]);
        },
      );
    } catch (e) {
      toast(context, title: 'Error: $e', backgroundColor: AppColor.primaryColor);
      isLoadingImage = false;
      update(["isAddingReview"]);
    }
  }

  void removeReviewImage(int index) {
    reviewImages.removeAt(index);
    update(["isAddingReview"]);
  }

  void clearReviewControllers() {
    reviewImages.clear();
    uploadedImageUrls = []; // List to store all uploaded image URLs
    files = {};
    uploadedUrls = {};
    isLoadingImage = false;
    reviewController.clear();
  }
}
