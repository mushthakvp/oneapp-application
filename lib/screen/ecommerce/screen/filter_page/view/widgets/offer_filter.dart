import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../const/colors.dart';
import '../../../product_listing/controller/product_listing_controller.dart';

class OfferFilter extends StatelessWidget {
  const OfferFilter({super.key, required this.obj});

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
          itemCount: obj.offers.length,
          itemBuilder: (context, index) {
            final size = obj.offers[index];
            return CheckboxListTile(
              side: BorderSide(
                color: AppColor.black.withOpacity(.2),
              ),
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: Text(
                "$size% off",
                style: TextStyle(
                  fontFamily: GoogleFonts.urbanist().fontFamily,
                  fontSize: 14,
                  color: AppColor.black,
                ),
              ),
              value: obj.offersIndex.contains(size),
              onChanged: (value) {
                obj.selectAndUnselectOffer(size);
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
