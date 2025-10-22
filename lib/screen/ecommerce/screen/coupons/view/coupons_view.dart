import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../const/colors.dart';
import '../../../../../const/responsive.dart';
import '../../../const/maintenance_view.dart';
import '../controller/coupon_controller.dart';
import 'widget/coupon_items.dart';

class CouponsView extends StatefulWidget {
  const CouponsView({super.key});

  @override
  State<CouponsView> createState() => _CouponsViewState();
}

class _CouponsViewState extends State<CouponsView> {
  final controller = Get.put(CouponController());
  final ScrollController _scrollControllerOne = ScrollController();

  @override
  void initState() {
    super.initState();
    controller.clearAllVariables();
    controller.getCouponsFunction(context: context);
    _setupScrollController();
  }

  void _setupScrollController() {
    _scrollControllerOne.addListener(() {
      if (_scrollControllerOne.position.pixels == _scrollControllerOne.position.maxScrollExtent) {
        // Load more data when reaching the bottom
        if (!controller.isLoading && controller.hasMoreData) {
          controller.getCouponsFunction(context: context, isLoadMore: true);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff9f9f9),
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: const Color(0xfff9f9f9),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Container(
            height: 36,
            width: 36,
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColor.black,
                width: .2,
              ),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.arrow_back,
              size: 18,
              color: Colors.black,
            ),
          ),
        ),
        title: const Text(
          "Coupons",
          style: TextStyle(
            color: AppColor.black,
            fontSize: 18,
          ),
        ),
      ),
      body: GetBuilder(
          init: controller,
          id: 'isLoading',
          builder: (objs) {
            return objs.isPageDataEmpty
                ? const MaintenanceView(
                    image:
                        'https://res.cloudinary.com/dynnpmqv1/image/upload/v1735291179/45c5d77a86957bd6d99beff87b1ebb40_wfw6w2.gif',
                    subtitle: 'It seems like you don’t have any coupons right now. Keep an eye out for upcoming deals!',
                    title: 'Oops, No Coupons Here',
                  )
                : Skeletonizer(
                    enabled: objs.isLoading,
                    enableSwitchAnimation: objs.isLoading,
                    child: SingleChildScrollView(
                      controller: _scrollControllerOne,
                      padding: EdgeInsets.symmetric(
                        horizontal: Responsive.width * 4.5,
                        vertical: Responsive.height * 2,
                      ),
                      child: Column(
                        children: [
                          textFieldWidget(
                            context,
                            controller: controller.couponApplyController,
                            hint: "Enter Coupon Code",
                          ),
                          SizedBox(height: Responsive.height * 2),
                          ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: objs.ecomCouponList.length,
                            itemBuilder: (context, index) {
                              return CouponItems(
                                controller: controller,
                                coupon: objs.ecomCouponList[index],
                              );
                            },
                            separatorBuilder: (context, index) => const SizedBox(height: 16),
                          )
                        ],
                      ),
                    ),
                  );
          }),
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
        suffix: GestureDetector(
          onTap: () {},
          child: Text(
            "APPLY",
            style: TextStyle(
              color: AppColor.black,
              fontSize: 14,
              fontFamily: GoogleFonts.urbanist().fontFamily,
            ),
          ),
        ),
      ),
    );
  }
}
