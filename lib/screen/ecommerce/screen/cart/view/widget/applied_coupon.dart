// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../const/colors.dart';
import '../../controller/ecom_cart_controller.dart';

class AppliedCoupon extends StatelessWidget {
  final EcomCartController controller;
  const AppliedCoupon({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xfff9f9f9),
        border: Border.all(color: AppColor.black.withOpacity(.3), width: .3),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: AppColor.primaryColor,
            child: Center(
              child: Text(
                controller.getEcomCartModel.value.couponData?.discountType
                            .toString()
                            .toLowerCase() ==
                        'amount'
                    ? "Rs ${controller.getEcomCartModel.value.couponData?.discount}"
                    : "${controller.getEcomCartModel.value.couponData?.discount}%",
                style: TextStyle(
                  color: AppColor.white,
                  fontFamily: GoogleFonts.poppins().fontFamily,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  controller.getEcomCartModel.value.couponData?.couponName ??
                      "",
                  style: TextStyle(
                    color: AppColor.black,
                    fontFamily: GoogleFonts.poppins().fontFamily,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Coupon Applied",
                  style: TextStyle(
                    color: AppColor.green,
                    fontFamily: GoogleFonts.poppins().fontFamily,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            padding: const EdgeInsets.all(0.0),
            color: AppColor.primaryColor,
            icon: CircleAvatar(
              backgroundColor: AppColor.lightPrimaryColor,
              radius: 16,
              child: const Icon(
                Icons.close,
                color: AppColor.primaryColor,
                size: 16,
              ),
            ),
            onPressed: () {
              controller.removeCouponFunction(context: context);
            },
          ),
        ],
      ),
    );
  }
}
