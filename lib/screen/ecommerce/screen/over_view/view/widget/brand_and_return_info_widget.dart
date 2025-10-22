import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/responsive.dart';
import '../../../../const/svg_images.dart';
import '../../controller/over_view_controller.dart';

class BrandAndReturnInfoWidget extends StatelessWidget {
  final EcomOverViewController controller;
  const BrandAndReturnInfoWidget({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(
          Responsive.width * 2,
        ),
        color: Color(0xffDCE1FF),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                CircleAvatar(
                  radius: Responsive.radius * 6,
                  backgroundImage: CachedNetworkImageProvider(
                    controller.getProductDetailModel.data?.brand?.image ?? '',
                  ),
                  backgroundColor: AppColor.lightPrimaryColor,
                ),
                SizedBox(width: Responsive.width * 4),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        controller.getProductDetailModel.data?.brand?.name ?? '',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          fontFamily: GoogleFonts.urbanist().fontFamily,
                        ),
                      ),
                      Text(
                        controller.getProductDetailModel.data?.brand?.description ?? '',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          fontFamily: GoogleFonts.urbanist().fontFamily,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Divider(
            color: AppColor.black.withOpacity(0.1),
            height: 1,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 15),
            child: Row(
              children: [
                SvgPicture.string(
                  SvgCodes.returnImage,
                  color: AppColor.appPrimary,
                  height: Responsive.height * 4,
                ),
                SizedBox(width: Responsive.width * 5),
                Text(
                  controller.getProductDetailModel.data?.isReturn == true
                      ? '${controller.getProductDetailModel.data?.returnDuration}-Day Return Available'
                      : "No Return Available",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    fontFamily: GoogleFonts.urbanist().fontFamily,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
