import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/responsive.dart';
import '../../controller/coupon_controller.dart';
import '../../model/coupon_model.dart';

class CouponItems extends StatelessWidget {
  final EcomCoupon coupon;
  final CouponController controller;
  const CouponItems({super.key, required this.coupon, required this.controller});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: controller,
        id: 'isLoading',
        builder: (objs) {
          return Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColor.black,
                width: .2,
              ),
              color: const Color(0xffF8F8F8),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      height: Responsive.height * 6,
                      width: Responsive.height * 6,
                      decoration: BoxDecoration(
                        color: AppColor.primaryColor,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Center(
                        child: Text(
                          coupon.discountType == 'amount' ? "Rs.${coupon.discount}" : "${coupon.discount}%",
                          style: TextStyle(
                            fontSize: 18,
                            fontFamily: GoogleFonts.urbanist().fontFamily,
                            color: AppColor.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: Responsive.width * 3),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            coupon.couponName ?? '',
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: GoogleFonts.urbanist().fontFamily,
                              color: AppColor.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Remaining ${int.parse(coupon.maximumUsers.toString()) - int.parse(coupon.useCountPerUser.toString())} users",
                            style: TextStyle(
                              fontSize: 12,
                              fontFamily: GoogleFonts.urbanist().fontFamily,
                              color: AppColor.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: objs.couponId == coupon.id
                          ? () {}
                          : () {
                              controller.applyCouponFunction(context: context, tempCouponId: coupon.id ?? '');
                            },
                      child: Text(
                        objs.couponId == coupon.id ? 'Applied' : "Apply",
                        style: TextStyle(
                          fontSize: 14,
                          fontFamily: GoogleFonts.urbanist().fontFamily,
                          color: AppColor.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: Responsive.height * 2),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        coupon.description ?? '',
                        style: TextStyle(
                          fontSize: 13,
                          fontFamily: GoogleFonts.urbanist().fontFamily,
                          color: AppColor.black,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          );
        });
  }
}
