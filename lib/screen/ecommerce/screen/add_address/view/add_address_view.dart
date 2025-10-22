import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../const/colors.dart';
import '../../../../../const/common_widgets.dart';
import '../../../../../const/responsive.dart';
import '../controller/add_address_controller.dart';
import '../model/state_and_district.dart';
import 'district_view.dart';
import 'state_select.dart';

class AddAddressView extends StatefulWidget {
  const AddAddressView({super.key});

  @override
  State<AddAddressView> createState() => _AddAddressViewState();
}

class _AddAddressViewState extends State<AddAddressView> {
  final controller = Get.put(AddAddressController());

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: AppColor.white,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Container(
            height: 36,
            width: 36,
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColor.black,
                width: .2,
              ),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.arrow_back,
              size: 18,
              color: Colors.black,
            ),
          ),
        ),
        title: const Text(
          "Add Address",
          style: TextStyle(
            color: AppColor.black,
            fontSize: 18,
          ),
        ),
      ),
      body: GetBuilder<AddAddressController>(builder: (controller) {
        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: Responsive.width * 4.5,
            vertical: Responsive.height * 2,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AddressFieldWidget(
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Name is required';
                  }
                  return null;
                },
                controller: controller.nameController,
                hintText: 'Full Name',
              ),
              AddressFieldWidget(
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Mobile Number is required';
                  }
                  return null;
                },
                controller: controller.phoneController,
                hintText: 'Phone Number',
              ),
              AddressFieldWidget(
                keyboardType: TextInputType.streetAddress,
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Address is required';
                  }
                  return null;
                },
                controller: controller.addressController,
                hintText: 'Address',
                maxLines: 5,
              ),
              AddressFieldWidget(
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'State is required';
                  }
                  return null;
                },
                controller: controller.stateController,
                hintText: 'State',
                readOnly: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => StateSelectionScreen(
                        stateAndDistrict: stateAndDistrict,
                      ),
                    ),
                  );
                },
              ),
              AddressFieldWidget(
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'City is required';
                  }
                  return null;
                },
                controller: controller.cityController,
                hintText: 'City',
                readOnly: true,
                onTap: controller.stateController.text.isEmpty
                    ? () {
                        toast(context,
                            title: 'Please select a state before selecting city!', backgroundColor: Colors.red);
                      }
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const DistrictSelectionScreen(),
                          ),
                        );
                      },
              ),
              AddressFieldWidget(
                keyboardType: TextInputType.multiline,
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Pincode is required';
                  }
                  return null;
                },
                controller: controller.pinCodeController,
                hintText: 'Pincode',
              ),
              text(
                text: 'Address Title',
                size: 14,
                color: AppColor.labelTextColor,
                letterSpacing: .5,
                fontWeight: FontWeight.w400,
              ),
              const SizedBox(height: 13),
              GetBuilder(
                  init: controller,
                  id: 'isHome',
                  builder: (obj) {
                    return Row(
                      children: [
                        checkBoxWidget('Home', controller.isHome),
                        const SizedBox(width: 38),
                        checkBoxWidget('Work', controller.isWork),
                      ],
                    );
                  }),
              const SizedBox(height: 30),
              GestureDetector(
                onTap: () {
                  controller.addAddressFunction(context: context);
                },
                child: Container(
                  height: 55,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColor.primaryColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      "Save Address",
                      style: TextStyle(
                        color: AppColor.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        fontFamily: GoogleFonts.urbanist().fontFamily,
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        );
      }),
    );
  }

  Row checkBoxWidget(String title, bool isChecked) {
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            controller.setIsHomeFunction(title);
          },
          child: Container(
            width: 21,
            height: 21,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColor.primaryColor,
                width: 1,
              ),
              shape: BoxShape.circle,
            ),
            child: isChecked
                ? const CircleAvatar(
                    backgroundColor: Colors.red,
                  )
                : null,
          ),
        ),
        const SizedBox(width: 8),
        text(
          text: title,
          size: 14,
          color: AppColor.black,
          fontWeight: FontWeight.w400,
        ),
      ],
    );
  }
}

class AddressFieldWidget extends StatelessWidget {
  const AddressFieldWidget({
    super.key,
    this.validator,
    required this.controller,
    this.hintText,
    this.maxLines,
    this.onTap,
    this.readOnly,
    this.keyboardType,
  });
  final String? Function(String?)? validator;
  final TextEditingController controller;
  final String? hintText;
  final int? maxLines;
  final Function()? onTap;
  final bool? readOnly;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          hintText ?? '',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColor.black,
            fontFamily: GoogleFonts.urbanist().fontFamily,
          ),
        ),
        SizedBox(height: Responsive.height * 1),
        TextFormField(
          onTap: onTap,
          keyboardType: keyboardType ?? TextInputType.name,
          readOnly: readOnly ?? false,
          maxLines: maxLines,
          validator: validator,
          controller: controller,
          onTapOutside: (event) => FocusScope.of(context).unfocus(),
          style: TextStyle(
            fontSize: Responsive.text * 1.8,
            fontFamily: GoogleFonts.urbanist().fontFamily,
            color: AppColor.black,
          ),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(
              color: AppColor.black.withOpacity(0.5),
              fontSize: Responsive.text * 1.8,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: AppColor.black.withOpacity(0.2),
                width: .3,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: AppColor.black.withOpacity(0.2),
                width: .3,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: AppColor.black.withOpacity(0.2),
                width: .3,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: AppColor.primaryColor.withOpacity(0.2),
                width: .3,
              ),
            ),
            fillColor: AppColor.grey,
            filled: true,
          ),
        ),
        SizedBox(height: Responsive.height * 2),
      ],
    );
  }
}
