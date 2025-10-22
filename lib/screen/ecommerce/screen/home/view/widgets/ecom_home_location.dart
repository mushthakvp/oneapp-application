import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../const/colors.dart';
import '../../../../const/svg_images.dart';
import '../../controller/ecom_home_controller.dart';

class EcomHomeLocation extends StatelessWidget {
  final EcomHomeController controller;
  const EcomHomeLocation({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: controller,
      id: 'isLoadingLocation',
      builder: (obj) {
        return Skeletonizer(
          enabled: obj.isLoadingLocation.value,
          enableSwitchAnimation: obj.isLoadingLocation.value,
          child: Row(
            children: [
              SvgPicture.string(SvgCodes.locationPinSvg, color: AppColor.white),
              const SizedBox(width: 10),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Deliver to ',
                        style: TextStyle(
                          fontFamily: GoogleFonts.urbanist().fontFamily,
                          fontWeight: FontWeight.w300,
                          color: AppColor.white,
                          fontSize: 14,
                        ),
                      ),
                      TextSpan(
                        text: obj.location.value,
                        style: TextStyle(
                          overflow: TextOverflow.ellipsis,
                          color: AppColor.white.withOpacity(0.6),
                          fontFamily: GoogleFonts.urbanist().fontFamily,
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
