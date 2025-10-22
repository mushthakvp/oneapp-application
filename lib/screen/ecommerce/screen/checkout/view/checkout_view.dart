import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:oneapp/const/common_widgets.dart';
import 'package:oneapp/const/sized_box.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../const/assets.dart';
import '../../../../../const/colors.dart';
import '../../../../../const/responsive.dart';
import '../../add_address/view/add_address_view.dart';
import '../../cart/controller/ecom_cart_controller.dart';
import '../../cart/view/widget/checkout_amount_view.dart';
import '../../saved_address/controller/address_controller.dart';
import '../../saved_address/model/ecom_address_model.dart';
import '../controller/checkout_controller.dart';
import 'widget/address_listing.dart';

class CheckoutView extends StatefulWidget {
  const CheckoutView({super.key});

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  final controller = Get.put(CheckoutController());
  final cartController = Get.put(EcomCartController());

  final addressController = Get.put(EcomAddressController());

  @override
  void initState() {
    super.initState();
    addressController.getSavedAddressFunction(context: context);
    controller.getCurrentLocation();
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
              border: Border.all(color: AppColor.black, width: .2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.arrow_back, size: 18, color: Colors.black),
          ),
        ),
        title: const Text(
          "Checkout",
          style: TextStyle(color: AppColor.black, fontSize: 18),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: Responsive.width * 4,
          vertical: Responsive.height * 2,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    "Select Shipping Address",
                    style: TextStyle(
                      color: AppColor.black,
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                      letterSpacing: -.5,
                    ),
                  ),
                ),
                TextButton(
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 5,
                    ),
                    minimumSize: Size.zero,
                    side: BorderSide(
                      color: AppColor.black.withOpacity(.1),
                      width: 1,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    addressController.clearAllVariables();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AddAddressView(),
                      ),
                    );
                  },
                  child: const Text(
                    "Add New Address",
                    style: TextStyle(
                      color: AppColor.black,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            GetBuilder(
              init: addressController,
              id: 'isLoading',
              builder: (obj) {
                return Skeletonizer(
                  enabled: obj.isLoading,
                  enableSwitchAnimation: obj.isLoading,
                  child: obj.isLoading
                      ? AddressListing(
                          index: -1,
                          isSetAddressId: true,
                          isFromCheckout: true,
                          shippingAddress: ShippingAddress(),
                          title: 'home',
                          address: 'address',
                        )
                      : ListView.separated(
                          itemCount: obj.shippingAddressList.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            final item = obj.shippingAddressList[index];
                            return GestureDetector(
                              onTap: () {
                                controller.setAddressId(item.id ?? '');
                              },
                              child: GetBuilder(
                                init: controller,
                                id: 'addressId',
                                builder: (obj) {
                                  return AddressListing(
                                    index: index,
                                    isSetAddressId:
                                        controller.addressId == item.id,
                                    isFromCheckout: true,
                                    shippingAddress: item,
                                    address:
                                        "${item.address},${item.city},${item.state},${item.pinCode}",
                                    title: item.title ?? '',
                                  );
                                },
                              ),
                            );
                          },
                          separatorBuilder: (context, index) {
                            return const SizedBox(height: 14);
                          },
                        ),
                );
              },
            ),
            Divider(height: 1, color: AppColor.black.withOpacity(.1)),
            const SizedBox(height: 14),
            const Text(
              "Order Summary",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 14),
            CheckoutAmountView(
              ecomCartModel: cartController.getEcomCartModel.value,
            ),
            const SizedBox(height: 22),
            const SizedBox(height: 16),
            GetBuilder(
              init: controller,
              id: 'isLoading',
              builder: (obj) {
                return GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (context) {
                        return Container(
                          decoration: BoxDecoration(
                            color: AppColor.white,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20),
                            ),
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 30,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              text(
                                text: 'Choose Payment Method',
                                fontWeight: FontWeight.w500,
                                size: 18,
                                color: AppColor.black,
                              ),
                              SizeBoxH(20),
                              paymentMethodContainer(
                                payPalSvg,
                                'paypal',
                                width: Responsive.width * 100,
                              ),
                              const SizedBox(height: 20),
                              paymentMethodContainer(
                                stripeSvg,
                                'stripe',
                                width: Responsive.width * 100,
                              ),
                              const SizedBox(height: 20),
                              paymentMethodContainer(
                                walletIcon,
                                'wallet',
                                width: Responsive.width * 100,
                              ),
                              const SizedBox(height: 20),
                              button(
                                name: 'Continue',
                                onTap: () {
                                  log('asdadas');
                                  controller.bookDoctorSlotFunction(
                                    context: context,
                                  );
                                },
                                width: Responsive.width * 100,
                                isLoading: obj.isLoading,
                                height: 60,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ],
                          ),
                        );
                      },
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
                      child: obj.isLoading
                          ? const CircularProgressIndicator(
                              color: AppColor.white,
                            )
                          : Text(
                              "Pay Now",
                              style: TextStyle(
                                color: AppColor.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                fontFamily: GoogleFonts.urbanist().fontFamily,
                              ),
                            ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget paymentMethodContainer(String svg, String type, {double? width}) {
    return GetBuilder<CheckoutController>(
      builder: (controller) {
        return GestureDetector(
          onTap: () {
            controller.setSelectedPaymentTypeFn(type);
          },
          child: Container(
            width: width,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xffF75555).withOpacity(.05),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: AppColor.white,
                  ),
                  height: 58,
                  width: 70,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: SvgPicture.string(svg),
                  ),
                ),
                SizeBoxV(20),
                Expanded(
                  child: text(
                    text: type,
                    fontWeight: FontWeight.w500,
                    size: 16,
                    color: AppColor.black,
                  ),
                ),
                CircleAvatar(
                  backgroundColor: AppColor.appPrimary,
                  radius: 10,
                  child: CircleAvatar(
                    backgroundColor: AppColor.white,
                    radius: 9,
                    child: CircleAvatar(
                      backgroundColor: controller.selectedPaymentMethod == type
                          ? AppColor.appPrimary
                          : Colors.transparent,
                      radius: 6,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
