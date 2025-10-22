import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../const/colors.dart';
import '../../../product_listing/controller/product_listing_controller.dart';

class SizeFilter extends StatelessWidget {
  const SizeFilter({super.key, required this.obj});

  final EcomProductListingController obj;

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      id: "sizeFilter",
      init: obj,
      builder: (context) {
        return ListView.builder(
          padding: const EdgeInsets.only(
            top: 12,
          ),
          itemCount: obj.sizesList.length,
          itemBuilder: (context, index) {
            final size = obj.sizesList[index];
            return CheckboxListTile(
              side: BorderSide(
                color: AppColor.black.withOpacity(.2),
              ),
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: Text(
                size,
                style: TextStyle(
                  fontFamily: GoogleFonts.urbanist().fontFamily,
                  fontSize: 14,
                  color: AppColor.black,
                ),
              ),
              value: obj.sizesIndex.contains(size),
              onChanged: (value) {
                obj.selectAndUnselectSize(size);
              },
              checkColor: AppColor.white,
              activeColor: AppColor.primaryColor.withOpacity(.8),
            );
          },
        );
      },
    );
  }
}
