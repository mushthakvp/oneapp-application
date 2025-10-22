import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:get/instance_manager.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../const/colors.dart';
import '../../../../../const/common_widgets.dart';
import '../../../../../const/responsive.dart';
import '../../../const/maintenance_view.dart';
import '../../checkout/view/checkout_view.dart';
import '../../coupons/view/coupons_view.dart';
import '../controller/ecom_cart_controller.dart';
import 'widget/applied_coupon.dart';
import 'widget/cart_items.dart';
import 'widget/checkout_amount_view.dart';
import 'widget/coupon_button.dart';

class MyCartView extends StatefulWidget {
  const MyCartView({super.key, required this.backButton});

  final bool backButton;

  @override
  State<MyCartView> createState() => _MyCartViewState();
}

class _MyCartViewState extends State<MyCartView> {
  final controller = Get.put(EcomCartController());

  @override
  void initState() {
    controller.getCartDataFunction(context: context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff9f9f9),
      appBar: AppBar(
        automaticallyImplyLeading: widget.backButton,
        centerTitle: false,
        backgroundColor: const Color(0xfff9f9f9),
        leading: widget.backButton
            ? IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Container(
                  height: 36,
                  width: 36,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColor.black, width: .2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_back,
                    size: 18,
                    color: Colors.black,
                  ),
                ),
              )
            : null,
        title: text(
          size: 18,
          color: AppColor.black,
          fontWeight: FontWeight.w700,
          text: "My Cart",
        ),
      ),
      body: SingleChildScrollView(
        child: GetBuilder(
          init: controller,
          id: 'isLoading',
          builder: (objs) {
            return objs.isApiError.value == true
                ? const MaintenanceView(
                    image:
                        'https://res.cloudinary.com/dbcwetg1q/image/upload/v1730991184/onefreezone/8a50f4959d713c162c874b34254316fa.gif.gif',
                    subtitle:
                        'Our team is working hard to improve your experience. Please check back soon!',
                    title: 'We’re Undergoing Maintenance',
                  )
                : objs.getEcomCartModel.value.cart?.isEmpty == true
                ? const MaintenanceView(
                    image:
                        'https://res.cloudinary.com/dsvuvx1iq/image/upload/v1735033201/gxv4ofski1xbgk0k34jv.gif',
                    subtitle:
                        'Looks like you haven’t added anything yet. Start shopping to fill it up!',
                    title: 'Your Cart is Empty',
                  )
                : Skeletonizer(
                    enabled: objs.isLoading.value,
                    child: Column(
                      children: [
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 15,
                          ),
                          itemCount:
                              controller.getEcomCartModel.value.cart?.length ??
                              0,
                          itemBuilder: (context, index) {
                            return CartItems(
                              cart: controller
                                  .getEcomCartModel
                                  .value
                                  .cart?[index],
                              controller: controller,
                              index: index,
                            );
                          },
                          separatorBuilder: (context, index) {
                            return const SizedBox(height: 16);
                          },
                        ),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 16,
                          ),
                          decoration: const BoxDecoration(
                            color: AppColor.white,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(30),
                              topRight: Radius.circular(30),
                            ),
                          ),
                          child: Column(
                            children: [
                              Visibility(
                                visible:
                                    controller
                                        .getEcomCartModel
                                        .value
                                        .couponData ==
                                    null,
                                replacement: AppliedCoupon(
                                  controller: controller,
                                ),
                                child: CouponButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const CouponsView(),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(height: 20),
                              CheckoutAmountView(
                                ecomCartModel:
                                    controller.getEcomCartModel.value,
                              ),
                              const SizedBox(height: 16),
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const CheckoutView(),
                                    ),
                                  );
                                },
                                child: Container(
                                  height: 55,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: AppColor.primaryColor,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Checkout",
                                      style: TextStyle(
                                        color: AppColor.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        fontFamily:
                                            GoogleFonts.urbanist().fontFamily,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: Responsive.height * 10),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
          },
        ),
      ),
    );
  }

  Widget amountInfo({
    required String title,
    required String amount,
    required bool bold,
  }) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              color: AppColor.black,
              fontSize: bold ? 18 : 16,
              fontWeight: bold ? FontWeight.bold : FontWeight.w400,
              letterSpacing: -.5,
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              color: AppColor.black,
              fontSize: bold ? 18 : 16,
              fontWeight: bold ? FontWeight.bold : FontWeight.w400,
              letterSpacing: -.5,
            ),
          ),
        ],
      ),
    );
  }
}
