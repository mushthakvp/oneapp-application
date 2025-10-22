import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/responsive.dart';
import '../../../const/svg_images.dart';
import '../../cart/model/ecom_cart_model.dart';
import '../../cart/view/widget/checkout_amount_view.dart';
import '../../order_history/controller/order_history_controller.dart';
import '../../order_tracking/view/order_tracking_view.dart';
import '../controller/order_history_detail_controller.dart';
import 'widget/address_view.dart';
import 'widget/item_show_widget.dart';
import 'widget/order_button_widget.dart';
import 'widget/review_content_widget.dart';

class OrderHistoryDetailView extends StatefulWidget {
  const OrderHistoryDetailView({super.key, required this.status});

  final String status;

  @override
  State<OrderHistoryDetailView> createState() => _OrderHistoryDetailViewState();
}

class _OrderHistoryDetailViewState extends State<OrderHistoryDetailView> {
  final orderControllers = Get.find<OrderHistoryController>();
  final controller = Get.put(OrderHistoryDetailController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColor.white,
        appBar: AppBar(
          centerTitle: false,
          backgroundColor: AppColor.white,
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
            "Orders",
            style: TextStyle(
              color: AppColor.black,
              fontSize: 18,
            ),
          ),
        ),
        body: SafeArea(
          child: GetBuilder(
              init: controller,
              id: 'isLoading',
              builder: (objs) {
                return Skeletonizer(
                  enabled: objs.isLoading,
                  enableSwitchAnimation: objs.isLoading,
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: Responsive.width * 4,
                      vertical: Responsive.height * 1.5,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ItemShowWidget(
                          controller: controller,
                          widget: widget,
                          orderControllers: orderControllers,
                        ),
                        SizedBox(height: Responsive.height * 3),
                        Text(
                          "Order Details",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            fontFamily: GoogleFonts.urbanist().fontFamily,
                          ),
                        ),
                        const Divider(
                          color: AppColor.black,
                          thickness: .2,
                          height: 30,
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: AppColor.grey,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: CheckoutAmountView(
                            ecomCartModel: EcomCartModel(
                              couponDiscount: controller.getOrderDetailsModel.order?.couponDiscount ?? 0,
                              total: controller.total.toDouble(),
                              discount: controller.getOrderDetailsModel.order?.discount ?? 0,
                              offerPrice:
                                  (double.parse(controller.getOrderDetailsModel.order?.offerPrice.toString() ?? '0') *
                                      double.parse(controller.getOrderDetailsModel.order?.quantity.toString() ?? '0')),
                              subTotal: controller.getOrderDetailsModel.order?.offerPrice ?? 0,
                              tax: controller.getOrderDetailsModel.order?.tax ?? 0,
                            ),
                          ),
                        ),
                        SizedBox(height: Responsive.height * 3),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => OrderTrackingView(
                                  orderId: controller.getOrderDetailsModel.order?.id ?? '',
                                ),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: AppColor.black,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColor.white.withOpacity(.2),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: SvgPicture.string(
                                    SvgCodes.trackVehicle,
                                  ),
                                ),
                                SizedBox(width: Responsive.width * 3),
                                Text(
                                  "Track your order",
                                  style: TextStyle(
                                    color: AppColor.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w300,
                                    fontFamily: GoogleFonts.urbanist().fontFamily,
                                  ),
                                ),
                                const Spacer(),
                                const Icon(
                                  Icons.arrow_forward_ios,
                                  color: AppColor.white,
                                  size: 15,
                                ),
                                SizedBox(width: Responsive.width * 3),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: Responsive.height * 3),
                        Text(
                          "Shipping Address",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            fontFamily: GoogleFonts.urbanist().fontFamily,
                          ),
                        ),
                        const Divider(
                          color: AppColor.black,
                          thickness: .2,
                          height: 30,
                        ),
                        AddressView(controller: controller),
                        SizedBox(height: Responsive.height * 5),
                        if (controller.getOrderDetailsModel.order?.orderStatus?.toString().toLowerCase() == 'delivered')
                          OrderButtonWidget(
                            isLoading: false,
                            onTap: () {
                              showCustomDialog(
                                context,
                                widget: ReviewContentWidget(
                                  orderController: controller,
                                  controller: controller.reviewController,
                                ),
                              );
                            },
                            text: "Rate this order",
                          ),
                        SizedBox(height: Responsive.height * 2),
                        // OrderButtonWidget(
                        //   onTap: () {
                        //     showModalBottomSheet(
                        //       isScrollControlled: true,
                        //       context: context,
                        //       builder: (context) {
                        //         return CancelOrderSheet(
                        //           controller: controller,
                        //           onCancelOrder: () {
                        //             showCustomDialog(
                        //               context,
                        //               widget: const CancelConfirmWidget(),
                        //             );
                        //           },
                        //           refundAmount: "RS 100",
                        //         );
                        //       },
                        //     );
                        //   },
                        //   text: "Cancel Order",
                        // ),
                        SizedBox(height: Responsive.height * 5),
                      ],
                    ),
                  ),
                );
              }),
        ));
  }

  void showCustomDialog(
    BuildContext context, {
    required Widget widget,
  }) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      pageBuilder: (context, animation, secondaryAnimation) {
        return const Center(child: SizedBox.shrink());
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        final tween = Tween<Offset>(
          begin: const Offset(0, 1),
          end: const Offset(0, 0),
        );
        final offsetAnimation = animation.drive(tween);
        return SlideTransition(
          position: offsetAnimation,
          child: Dialog(
            insetPadding: const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            backgroundColor: AppColor.white,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: widget,
            ),
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 500),
    );
  }
}
