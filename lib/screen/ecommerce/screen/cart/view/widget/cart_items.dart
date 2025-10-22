// ignore_for_file: deprecated_member_use

import 'dart:developer';

import 'package:animated_flip_counter/animated_flip_counter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/common_widgets.dart';
import '../../../../const/svg_images.dart';
import '../../controller/ecom_cart_controller.dart';
import '../../model/ecom_cart_model.dart';

class CartItems extends StatelessWidget {
  final EcomCart? cart;
  final int index;
  final EcomCartController controller;
  const CartItems({
    super.key,
    required this.cart,
    required this.index,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    log(cart?.images?[0] ?? 'No image');
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColor.transparent,
        border: Border.all(
          color: AppColor.black.withOpacity(.3),
          width: .3,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                image(
                  url: cart?.images?[0] ?? '',
                  radius: 10,
                  height: 100,
                  width: 120,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        cart?.name ?? '',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          fontFamily: GoogleFonts.urbanist().fontFamily,
                          color: AppColor.black,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: const Color.fromARGB(255, 246, 245, 245),
                            ),
                            child: Center(
                              child: Text(
                                cart?.size ?? '',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: GoogleFonts.urbanist().fontFamily,
                                  color: AppColor.black,
                                ),
                              ),
                            ),
                          ),
                          const Spacer(),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                "RS.${cart?.price?.toStringAsFixed(2) ?? 0.0}",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: GoogleFonts.urbanist().fontFamily,
                                  color: AppColor.primaryColor,
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                              Text(
                                "RS.${cart?.offerPrice?.toStringAsFixed(2) ?? 0.0}",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: GoogleFonts.urbanist().fontFamily,
                                  color: AppColor.black,
                                ),
                              ),
                            ],
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
          Divider(
            height: 0,
            color: AppColor.black.withOpacity(.3),
            thickness: .3,
          ),
          Row(
            children: [
              TextButton(
                onPressed: () {
                  controller.moveToWishListFromCartFunction(
                    context: context,
                    productId: cart?.productId ?? '',
                  );
                },
                child: Text(
                  "Move to Wishlist",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    fontFamily: GoogleFonts.urbanist().fontFamily,
                    color: AppColor.black,
                  ),
                ),
              ),
              const Spacer(),
              SizedBox(
                height: 23,
                width: 23,
                child: IconButton(
                  padding: const EdgeInsets.all(0.0),
                  color: AppColor.primaryColor,
                  icon: SvgPicture.string(
                    SvgCodes.deleteIcon,
                    color: AppColor.primaryColor,
                  ),
                  onPressed: () {
                    controller.productCartActionFunction(
                      action: 'remove',
                      context: context,
                      index: index,
                      productId: cart?.productId ?? '',
                      sizeId: cart?.sizeId ?? '',
                    );
                  },
                ),
              ),
              const SizedBox(width: 8),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  color: const Color.fromARGB(255, 246, 245, 245),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                child: Row(
                  children: [
                    SizedBox(
                      height: 23,
                      width: 23,
                      child: IconButton(
                        padding: const EdgeInsets.all(0.0),
                        color: AppColor.primaryColor,
                        icon: const CircleAvatar(
                          backgroundColor: AppColor.white,
                          radius: 23,
                          child: Icon(
                            Icons.remove,
                            color: AppColor.primaryColor,
                            size: 18,
                          ),
                        ),
                        onPressed: cart?.quantity == 1
                            ? null
                            : () {
                                log(cart?.quantity.toString() ?? '0');
                                controller.productCartActionFunction(
                                  action: 'decrement',
                                  context: context,
                                  index: index,
                                  productId: cart?.productId ?? '',
                                  sizeId: cart?.sizeId ?? '',
                                );
                              },
                      ),
                    ),
                    const SizedBox(width: 10),
                    GetBuilder(
                        init: controller,
                        id: 'isLoading',
                        builder: (objs) {
                          return AnimatedFlipCounter(
                            duration: const Duration(milliseconds: 500),
                            value: cart?.quantity?.toDouble() ?? 0, // pass in a value like 2014
                          );
                        }),
                    const SizedBox(width: 10),
                    SizedBox(
                      height: 23,
                      width: 23,
                      child: IconButton(
                        padding: const EdgeInsets.all(0.0),
                        color: AppColor.primaryColor,
                        icon: const CircleAvatar(
                          backgroundColor: AppColor.white,
                          radius: 23,
                          child: Icon(
                            Icons.add,
                            color: AppColor.primaryColor,
                            size: 18,
                          ),
                        ),
                        onPressed: () {
                          log(cart?.availableStock.toString() ?? '0');
                          if (double.parse(cart!.quantity.toString()) ==
                                  double.parse(cart!.availableStock.toString()) ||
                              double.parse(cart!.quantity.toString()) > double.parse(cart!.availableStock.toString())) {
                            toast(context, title: 'Product is out of stock', backgroundColor: AppColor.redColor);
                            return;
                          }
                          controller.productCartActionFunction(
                            action: 'increment',
                            context: context,
                            index: index,
                            productId: cart?.productId ?? '',
                            sizeId: cart?.sizeId ?? '',
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
            ],
          ),
        ],
      ),
    );
  }
}
