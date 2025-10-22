import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/responsive.dart';
import '../../../product_listing/controller/product_listing_controller.dart';

class BrandFilter extends StatelessWidget {
  const BrandFilter({super.key, required this.obj});

  final EcomProductListingController obj;

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: obj,
      id: "brandFilter",
      builder: (obj) {
        return Column(
          children: [
            SizedBox(height: Responsive.height * 2),
            textFieldWidget(
              context,
              controller: obj.brandSearchController,
              hint: "Search Brand",
            ),
            SizedBox(height: Responsive.height * 1),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.only(
                  top: Responsive.height * 2,
                  bottom: Responsive.height * 2,
                ),
                itemCount: obj.brandList.length,
                itemBuilder: (context, index) {
                  final brand = obj.brandList[index];
                  return CheckboxListTile(
                    side: BorderSide(
                      color: AppColor.black.withOpacity(.2),
                    ),
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    value: obj.brandsIndex.contains(brand.name),
                    onChanged: (value) {
                      obj.selectAndUnselectBrand(brand.id ?? '');
                    },
                    title: Text(
                      brand.name ?? '',
                      style: TextStyle(
                        fontFamily: GoogleFonts.urbanist().fontFamily,
                        fontSize: 14,
                        color: AppColor.black.withOpacity(.8),
                      ),
                    ),
                    checkColor: AppColor.white,
                    activeColor: AppColor.primaryColor.withOpacity(.8),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget textFieldWidget(BuildContext context, {required controller, required String hint}) {
    return TextFormField(
      controller: controller,
      onTapOutside: (event) => FocusScope.of(context).unfocus(),
      decoration: InputDecoration(
        fillColor: AppColor.grey,
        filled: true,
        hintText: hint,
        hintStyle: TextStyle(
          fontSize: 14,
          fontFamily: GoogleFonts.urbanist().fontFamily,
          color: AppColor.black.withOpacity(.5),
        ),
        border: OutlineInputBorder(
          gapPadding: 0,
          borderSide: BorderSide(
            color: AppColor.black.withOpacity(.1),
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 0,
        ),
        focusedBorder: OutlineInputBorder(
          gapPadding: 0,
          borderSide: BorderSide(
            color: AppColor.black.withOpacity(.1),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          gapPadding: 0,
          borderSide: BorderSide(
            color: AppColor.black.withOpacity(.1),
          ),
        ),
        disabledBorder: OutlineInputBorder(
          gapPadding: 0,
          borderSide: BorderSide(
            color: AppColor.black.withOpacity(.1),
          ),
        ),
        errorBorder: OutlineInputBorder(
          gapPadding: 0,
          borderSide: BorderSide(
            color: AppColor.black.withOpacity(.1),
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          gapPadding: 0,
          borderSide: BorderSide(
            color: AppColor.black.withOpacity(.1),
          ),
        ),
      ),
    );
  }
}
