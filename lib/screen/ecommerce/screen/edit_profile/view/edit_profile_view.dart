import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:oneapp/const/assets.dart';
import 'package:oneapp/const/colors.dart';
import 'package:oneapp/const/common_widgets.dart';
import 'package:oneapp/const/responsive.dart';
import 'package:oneapp/const/sized_box.dart';
import 'package:oneapp/screen/ecommerce/const/svg_images.dart';
import 'package:oneapp/screen/ecommerce/screen/edit_profile/controller/edit_profile_controller.dart';
import 'package:oneapp/screen/ecommerce/screen/profile/view/profile_view.dart';

class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  final controller = Get.find<EditProfileController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      appBar: AppBar(
        surfaceTintColor: Colors.white,
        backgroundColor: AppColor.bgWhitish,
        leading: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: IconButton(
            icon: Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColor.black.withOpacity(.1)),
                shape: BoxShape.circle,
              ),
              child: CircleAvatar(
                backgroundColor: AppColor.transparent,
                radius: 20,
                child: SvgPicture.string(SvgCodes.backPopArrowIcon),
              ),
            ),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        centerTitle: false,
        title: text(
          text: 'Profile Edit',
          size: 18,
          color: AppColor.black.withOpacity(.6),
          fontWeight: FontWeight.w400,
        ),
      ),
      body: GetBuilder<EditProfileController>(
        builder: (controller) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: SizedBox(
                    width: 100,
                    height: 100,
                    child: Stack(
                      children: [
                        controller.profileImageUrl == ''
                            ? EmptyProfilePictureWidget(
                                isLoading: controller.isPictureLoading,
                              )
                            : image(
                                width: 80,
                                height: 80,
                                radius: 7,
                                url: controller.profileImageUrl,
                              ),
                        Positioned(
                          bottom: 10,
                          right: 2,
                          child: GestureDetector(
                            onTap: () {
                              controller.imagePicker(
                                context: context,
                                imageId: 'image1',
                              );
                            },
                            child: Container(
                              width: 32,
                              height: 32,
                              padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                color: AppColor.white,
                                borderRadius: BorderRadius.circular(5),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 5,
                                    blurRadius: 7,
                                    offset: const Offset(
                                      0,
                                      3,
                                    ), // changes position of shadow
                                  ),
                                ],
                              ),
                              child: Container(
                                // width: 32,
                                // height: 32,
                                decoration: BoxDecoration(
                                  color: AppColor.appPrimary.withOpacity(.4),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [SvgPicture.string(cameraIconSvg)],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                text(
                  size: 16,
                  text: 'Full Name',
                  color: AppColor.black.withOpacity(.6),
                  fontFamily: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w500,
                  ).fontFamily,
                ),
                const SizeBoxH(16),
                buildCommonTextFormField(
                  bgColor: Colors.transparent,
                  hintText: "Enter Full Name",
                  borderColor: AppColor.black.withOpacity(.1),
                  keyboardType: TextInputType.name,
                  textInputAction: TextInputAction.next,
                  controller: controller.nameController,
                  context: context,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                ),
                const SizeBoxH(20),
                text(
                  size: 16,
                  text: 'Phone Number',
                  color: AppColor.black.withOpacity(.6),
                  fontFamily: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w500,
                  ).fontFamily,
                ),
                const SizeBoxH(16),
                buildCommonTextFormField(
                  bgColor: Colors.transparent,
                  hintText: "Enter your phone number",
                  borderColor: AppColor.black.withOpacity(.1),
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  controller: controller.phoneController,
                  context: context,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(16),
        child: button(
          name: "Save Changes",
          onTap: () {
            controller.handleSubmit(context);
          },
          color: AppColor.appPrimary,
          borderColor: AppColor.appPrimary,
          textColor: AppColor.white,
          fontWeight: FontWeight.w600,
          fontSize: 18,
          width: Responsive.width * 100,
          height: 54,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
