import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/responsive.dart';
import '../../../product_listing/controller/product_listing_controller.dart';

class PriceFilter extends StatefulWidget {
  const PriceFilter({super.key, required this.obj});

  final EcomProductListingController obj;

  @override
  State<PriceFilter> createState() => _PriceFilterState();
}

class _PriceFilterState extends State<PriceFilter> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: Responsive.height * 2),
        textFieldWidget(
          context,
          controller: widget.obj.minPriceController,
          hint: "Min",
        ),
        SizedBox(height: Responsive.height * 2),
        textFieldWidget(
          context,
          controller: widget.obj.maxPriceController,
          hint: "Max",
        ),
        SizedBox(height: Responsive.height * 2),
        GetBuilder(
          id: "rangeSlider",
          init: widget.obj,
          builder: (context) {
            return SliderTheme(
              data: SliderThemeData(
                trackHeight: 1.0,
                activeTrackColor: AppColor.black,
                inactiveTrackColor: AppColor.black,
                thumbColor: AppColor.black,
                overlayColor: AppColor.black.withOpacity(0.2),
              ),
              child: RangeSlider(
                min: 0,
                max: 500000,
                values: widget.obj.values,
                onChanged: (RangeValues newValues) {
                  widget.obj.changeValues(newValues);
                },
                activeColor: AppColor.black,
              ),
            );
          },
        ),
      ],
    );
  }

  Widget textFieldWidget(BuildContext context, {required controller, required String hint}) {
    return TextFormField(
      controller: controller,
      onTapOutside: (event) => FocusScope.of(context).unfocus(),
      decoration: InputDecoration(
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
        suffix: const Text("RS"),
      ),
    );
  }
}
