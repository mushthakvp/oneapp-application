// ignore_for_file: use_build_context_synchronously

import 'dart:developer';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:micons/micons.dart';
import 'package:oneapp/const/common_widgets.dart';
import 'package:oneapp/const/server_client.dart';
import 'package:oneapp/const/urls.dart';
import 'package:oneapp/screen/ecommerce/screen/profile/controller/profile_controller.dart';

class EditProfileController extends GetxController {
  final formKey = GlobalKey<FormState>();

  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  editProfileFunction({required BuildContext context}) async {
    try {
      var data = {
        "image": profileImageUrl,
        "name": nameController.text,
        "phone": phoneController.text,
      };
      List response = await ServerClient.post(
        data: data,
        post: true,
        Urls.updateProfileData,
        context,
      );
      log(response.last.toString());
      if (response.first >= 200 && response.first < 300) {
        final controller = Get.find<EcomUserProfileController>();
        controller.getProfileViewData(context: context);
        clearAllVariables();
        Navigator.of(context).pop();
        update();
      } else {
        toast(context, title: response.last, backgroundColor: Colors.red);

        update(["isAdding"]);
      }
    } catch (e) {
      update(["isAdding"]);
      debugPrint(e.toString());
    }
    update();
  }

  void clearAllVariables() {
    nameController = TextEditingController(text: '');
    phoneController = TextEditingController(text: '');
    profileImageUrl = '';
  }

  String tempImageUrl = '';
  String profileImageUrl = '';
  Map<String, File> files = {};
  Map<String, String> uploadedUrls = {};
  bool isPictureLoading = false;
  void imagePicker({
    required BuildContext context,
    required String imageId,
  }) async {
    File? tempImage = await pickImageFromGallery(imageId);
    files[imageId] = File(tempImage?.path ?? '');

    isPictureLoading = true;
    update();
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
        profileImageUrl = uploadedUrls["image1"] ?? '';
        log(profileImageUrl);
        isPictureLoading = false;
        update();
      },
      onError: (error) {
        isPictureLoading = false;
        update();
      },
    );
  }

  File? thumbnailImage1;
  String? imageTitle1;
  Future<File?> pickImageFromGallery(String imageId) async {
    isPictureLoading = true;
    update();

    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: false,
        type: FileType.custom,
        allowedExtensions: ['jpg', 'png', 'jpeg'],
      );
      var image = result?.files[0];
      if (image == null) return null;
      final imageTemporaryData = File(image.path!);
      thumbnailImage1 = imageTemporaryData;
      imageTitle1 = thumbnailImage1?.path.split('/').last ?? "";
      return imageTemporaryData;
    } finally {
      update();
    }
  }

  String? validateForm() {
    if (profileImageUrl.isEmpty) {
      return 'Please select profile picture';
    }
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
    if (phoneController.text.length < 4) {
      return 'Phone number is not valid!';
    }
    if (!RegExp(r'^[0-9]+$').hasMatch(phoneController.text)) {
      return 'Please enter valid phone number';
    }

    return null;
  }

  void handleSubmit(BuildContext context) {
    String? validationError = validateForm();

    if (validationError != null) {
      toast(context, title: validationError, backgroundColor: Colors.red);
      return;
    }

    editProfileFunction(context: context);
  }

  setDataToEditProfile({
    required String name,
    required String image,
    required String phone,
  }) {
    profileImageUrl = image;
    nameController = TextEditingController(text: name);
    phoneController = TextEditingController(text: phone);

    update();
  }
}
