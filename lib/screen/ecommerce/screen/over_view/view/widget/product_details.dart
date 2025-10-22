import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/responsive.dart';
import '../../controller/over_view_controller.dart';
import '../../model/ecom_product_detail_model.dart';

class ProductDetails extends StatelessWidget {
  const ProductDetails({
    super.key,
    required this.controller,
  });

  final EcomOverViewController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                controller.getProductDetailModel.data?.brand?.name ?? '',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  fontFamily: GoogleFonts.urbanist().fontFamily,
                  color: AppColor.black,
                  letterSpacing: 1,
                ),
              ),
            ),
            Icon(
              Icons.star,
              color: AppColor.yellow,
            ),
            GetBuilder(
                id: 'isReviewLoading',
                init: controller,
                builder: (obj) {
                  return Skeletonizer(
                    enabled: controller.isReviewLoading,
                    child: Text(
                      "${obj.getReviewModel.total ?? 0}",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        fontFamily: GoogleFonts.urbanist().fontFamily,
                        color: AppColor.black,
                        letterSpacing: 1,
                      ),
                    ),
                  );
                }),
          ],
        ),
        SizedBox(height: Responsive.height * 1.3),
        Text(
          controller.getProductDetailModel.data?.name ?? '',
          style: TextStyle(
            fontSize: 18,
            overflow: TextOverflow.ellipsis,
            fontWeight: FontWeight.w400,
            fontFamily: GoogleFonts.urbanist().fontFamily,
            color: AppColor.black,
          ),
        ),
        SizedBox(height: Responsive.height * 1.3),
        Row(
          children: [
            Text.rich(
              TextSpan(
                text: "RS.${controller.selectedSize?.offerPrice ?? ''} ",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  fontFamily: GoogleFonts.urbanist().fontFamily,
                  color: AppColor.black,
                ),
                children: [
                  TextSpan(
                    text: "RS.${controller.selectedSize?.price ?? ''}",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      fontFamily: GoogleFonts.urbanist().fontFamily,
                      color: AppColor.black,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: Responsive.width * 4),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: Responsive.width * 2.6,
                vertical: Responsive.height * .5,
              ),
              decoration: BoxDecoration(
                color: AppColor.primaryColor,
                borderRadius: BorderRadius.circular(
                  Responsive.width * 6,
                ),
              ),
              child: Center(
                child: Text(
                  ".${controller.selectedSize?.offerPercentage?.round() ?? ''}% OFF",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    fontFamily: GoogleFonts.urbanist().fontFamily,
                    color: AppColor.white,
                  ),
                ),
              ),
            )
          ],
        ),
        SizedBox(height: Responsive.height * 2),
        if (controller.getProductDetailModel.data?.variants?.isNotEmpty == true)
          Text(
            "Select Color",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              fontFamily: GoogleFonts.urbanist().fontFamily,
            ),
          ),
        if (controller.getProductDetailModel.data?.variants?.isNotEmpty == true)
          SizedBox(height: Responsive.height * 2),
        if (controller.getProductDetailModel.data?.variants?.isNotEmpty == true)
          SizedBox(
            height: Responsive.height * 8,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: controller.getProductDetailModel.data?.variants?.length,
              itemBuilder: (context, index) {
                final item = controller.getProductDetailModel.data?.variants?[index];
                return Padding(
                  padding: EdgeInsets.only(
                    right: Responsive.width * 3,
                  ),
                  child: InkWell(
                    onTap: () {
                      controller.getProductDetailDataFn(
                        context: context,
                        id: item?.variantId ?? '',
                      );
                    },
                    child: Container(
                      height: Responsive.height * 4,
                      width: Responsive.height * 8,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          Responsive.width * 2,
                        ),
                        image: DecorationImage(
                          image: CachedNetworkImageProvider(item?.images?[0] ?? ''),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        SizedBox(height: Responsive.height * 2),
        Text(
          "Select Size",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            fontFamily: GoogleFonts.urbanist().fontFamily,
          ),
        ),
        SizedBox(height: Responsive.height * 1),
        SizedBox(
          height: Responsive.height * 6,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: controller.getProductDetailModel.data?.sizes?.length,
            itemBuilder: (context, index) {
              final item = controller.getProductDetailModel.data?.sizes?[index];
              return Padding(
                padding: EdgeInsets.only(
                  right: Responsive.width * 3,
                ),
                child: InkWell(
                  onTap: () {
                    controller.selectSizeFunction(item ?? ProductSize());
                  },
                  child: Container(
                    height: Responsive.height * 2,
                    width: Responsive.height * 6,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        Responsive.width * 2,
                      ),
                      color: item?.size == controller.selectedSize?.size ? AppColor.bgWhitish : AppColor.grey,
                      border: Border.all(
                        color: item?.size != controller.selectedSize?.size
                            ? AppColor.bluishGrey
                            : AppColor.black.withOpacity(.1),
                        width: 1,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        item?.size ?? '',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          fontFamily: GoogleFonts.urbanist().fontFamily,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        SizedBox(height: Responsive.height * 1.5),
        Text(
          "Product Description",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            fontFamily: GoogleFonts.urbanist().fontFamily,
          ),
        ),
        SizedBox(height: Responsive.height * 1),
        Text(
          controller.getProductDetailModel.data?.description ?? '',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w300,
            color: AppColor.black.withOpacity(.6),
            wordSpacing: 3,
            fontFamily: GoogleFonts.urbanist().fontFamily,
          ),
        ),
      ],
    );
  }
}
