// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../const/colors.dart';
import '../../../../../const/responsive.dart';
import '../../product_listing/controller/product_listing_controller.dart';
import 'widgets/brand_filter.dart';
import 'widgets/color_filter.dart';
import 'widgets/filter_tittle.dart';
import 'widgets/offer_filter.dart';
import 'widgets/price_filter.dart';
import 'widgets/size_filter.dart';

class FilterView extends StatefulWidget {
  const FilterView({super.key});

  @override
  State<FilterView> createState() => _FilterViewState();
}

class _FilterViewState extends State<FilterView> {
  final controller = Get.put(EcomProductListingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: AppBar(
        backgroundColor: AppColor.white,
        automaticallyImplyLeading: false,
        title: Text(
          "Filter",
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontFamily: GoogleFonts.urbanist().fontFamily,
          ),
        ),
        centerTitle: false,
        actions: [
          TextButton(
            onPressed: () {
              controller.clearFilter(context);
              Navigator.pop(context);
            },
            child: Text(
              "Clear Filter",
              style: TextStyle(
                fontFamily: GoogleFonts.urbanist().fontFamily,
                fontSize: 14,
                color: AppColor.primaryColor,
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(
            color: AppColor.black.withOpacity(.1),
            height: 1.0,
          ),
        ),
      ),
      body: GetBuilder(
          init: controller,
          id: 'isFilterLoading',
          builder: (objs) {
            return Skeletonizer(
              enabled: objs.isFilterLoading,
              enableSwitchAnimation: objs.isFilterLoading,
              child: GetBuilder(
                id: "filterTittle",
                init: controller,
                builder: (obj) {
                  return Row(
                    children: [
                      Container(
                        width: Responsive.width * 35,
                        height: double.infinity,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xff1c1c84).withOpacity(0.3), Color(0xffFFFFFF).withOpacity(0.4)],
                            stops: [0, 0.5],
                            begin: Alignment(0.0, 0.0),
                            end: Alignment.bottomCenter,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FilterTittle(
                              title: "Price",
                              onTap: obj.changeIndex,
                              index: 0,
                              selectedIndex: obj.filterTittleIndex,
                              isSelected:
                                  obj.maxPriceController.text.isNotEmpty && obj.minPriceController.text.isNotEmpty,
                              selectedCount: 1,
                            ),
                            FilterTittle(
                              title: "Brand",
                              onTap: obj.changeIndex,
                              index: 1,
                              selectedIndex: obj.filterTittleIndex,
                              isSelected: obj.brandsIndex.isNotEmpty,
                              selectedCount: obj.brandsIndex.length,
                            ),
                            FilterTittle(
                              title: "Size",
                              onTap: obj.changeIndex,
                              index: 2,
                              selectedIndex: obj.filterTittleIndex,
                              isSelected: obj.sizesIndex.isNotEmpty,
                              selectedCount: obj.sizesIndex.length,
                            ),
                            FilterTittle(
                              title: "Color",
                              onTap: obj.changeIndex,
                              index: 3,
                              selectedIndex: obj.filterTittleIndex,
                              isSelected: obj.colorsIndex.isNotEmpty,
                              selectedCount: obj.colorsIndex.length,
                            ),
                            FilterTittle(
                              title: "Offer",
                              onTap: obj.changeIndex,
                              index: 4,
                              selectedIndex: obj.filterTittleIndex,
                              isSelected: obj.offersIndex.isNotEmpty,
                              selectedCount: obj.offersIndex.length,
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                          ),
                          child: switch (obj.filterTittleIndex) {
                            0 => PriceFilter(obj: obj),
                            1 => BrandFilter(obj: obj),
                            2 => SizeFilter(obj: obj),
                            3 => ColorFilters(obj: obj),
                            _ => OfferFilter(obj: obj),
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            );
          }),
      bottomSheet: Container(
        height: 80,
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: AppColor.white,
          boxShadow: [
            BoxShadow(
              color: AppColor.black.withOpacity(.3),
              blurRadius: 10,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          children: [
            SizedBox(width: Responsive.width * 4),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${controller.productList.length}",
                  style: TextStyle(
                    fontFamily: GoogleFonts.urbanist().fontFamily,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColor.black,
                  ),
                ),
                Text(
                  "Products Found",
                  style: TextStyle(
                    fontFamily: GoogleFonts.urbanist().fontFamily,
                    fontSize: 14,
                    color: AppColor.black,
                  ),
                ),
              ],
            ),
            const Spacer(),
            GestureDetector(
              onTap: () {
                controller.verifyFilter(context);
              },
              child: Container(
                width: Responsive.width * 40,
                height: Responsive.height * 6,
                decoration: BoxDecoration(
                  color: AppColor.primaryColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    "Apply",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      fontFamily: GoogleFonts.urbanist().fontFamily,
                      color: AppColor.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
