import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../const/colors.dart';
import '../../../product_listing/controller/product_listing_controller.dart';

class ColorFilters extends StatelessWidget {
  const ColorFilters({super.key, required this.obj});

  final EcomProductListingController obj;

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      id: "colorFilter",
      init: obj,
      builder: (context) {
        return ListView.builder(
          padding: const EdgeInsets.symmetric(
            vertical: 12,
          ),
          itemCount: obj.colorsList.length,
          itemBuilder: (context, index) {
            final color = obj.colorsList[index];
            return CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              side: BorderSide(
                color: AppColor.black.withOpacity(.2),
              ),
              title: Row(
                children: [
                  CircleAvatar(
                    radius: 10,
                    backgroundColor: AppColor.black,
                    child: CircleAvatar(
                      radius: 9.8,
                      backgroundColor: obj.hexToColor(color.colorCode ?? '#fff'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    color.color.toString().capitalize ?? '',
                    style: TextStyle(
                      fontFamily: GoogleFonts.urbanist().fontFamily,
                      fontSize: 14,
                      color: AppColor.black,
                    ),
                  ),
                ],
              ),
              value: obj.colorsIndex.contains(color.color),
              onChanged: (value) {
                obj.selectAndUnselectColor(color.color ?? '');
              },
              checkColor: AppColor.white,
              selectedTileColor: AppColor.primaryColor.withOpacity(.8),
              activeColor: AppColor.primaryColor.withOpacity(.8),
            );
          },
        );
      },
    );
  }
}
