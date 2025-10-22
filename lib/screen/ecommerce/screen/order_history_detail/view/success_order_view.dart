import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/instance_manager.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:oneapp/screen/ecommerce/screen/bottom_bar/view/ecom_bottom_bar_view.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/responsive.dart';
import '../../../const/svg_images.dart';
import '../../order_tracking/view/order_tracking_view.dart';
import '../controller/order_history_detail_controller.dart';

class OrderSuccessView extends StatefulWidget {
  final String orderId;
  const OrderSuccessView({super.key, required this.orderId});

  @override
  State<OrderSuccessView> createState() => _OrderSuccessViewState();
}

class _OrderSuccessViewState extends State<OrderSuccessView> {
  final controller = Get.put(OrderHistoryDetailController());
  @override
  void initState() {
    controller.getOrderDeailsByOrderId(context: context, id: widget.orderId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: GetBuilder(
            init: controller,
            id: 'isLoading',
            builder: (objs) {
              return Skeletonizer(
                enabled: objs.isLoading,
                enableSwitchAnimation: objs.isLoading,
                child: Column(
                  children: [
                    const SizedBox(height: 100),
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        // Main Container
                        Container(
                          padding: const EdgeInsets.all(16.0),
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: const Color(0xFF95E7BB),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            children: [
                              const SizedBox(height: 60), // Space for circle
                              Text(
                                'Thank You for Your Order !',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontFamily: GoogleFonts.urbanist().fontFamily,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                'Order Confirmed! Your order has been completed successfully. Visit your order history to view details and track your shipment',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: GoogleFonts.urbanist().fontFamily,
                                  color: AppColor.black.withOpacity(.4),
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 20),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  _buildInfoColumn(
                                    'Rs ${objs.total.toStringAsFixed(2)}',
                                    'Total Amount',
                                  ),
                                  _buildInfoColumn(
                                    'X${objs.getOrderDetailsModel.order?.quantity ?? 0}',
                                    'Item Ordered',
                                  ),
                                  _buildInfoColumn(
                                    addDaysAndFormat(
                                      objs
                                              .getOrderDetailsModel
                                              .shippingAddress
                                              ?.shippingAddress
                                              ?.createdAt ??
                                          DateTime.now(),
                                    ),
                                    'Estimated Date',
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        // Circle at top
                        Positioned(
                          top: -40,
                          left: 0,
                          right: 0,
                          child: Center(
                            child: Container(
                              width: 90,
                              height: 90,
                              decoration: const BoxDecoration(
                                color: AppColor.white,
                                shape: BoxShape.circle,
                              ),
                              child: Container(
                                margin: const EdgeInsets.all(6.0),
                                width: 60,
                                height: 60,
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      'https://res.cloudinary.com/dynnpmqv1/image/upload/v1735378827/newww_geoz1z.gif',
                                    ),
                                    fit: BoxFit.cover,
                                  ),
                                  color: Color(0xFF95E7BB),
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // Track Order Button
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                OrderTrackingView(orderId: widget.orderId),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 0,
                          vertical: 16,
                        ),
                        decoration: BoxDecoration(
                          color: AppColor.black,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            FadeInLeftBig(
                              child: SvgPicture.string(SvgCodes.trackVehicle),
                            ),
                            SizedBox(width: Responsive.width * 3),
                            Text(
                              "Track your order",
                              style: TextStyle(
                                color: AppColor.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                fontFamily: GoogleFonts.urbanist().fontFamily,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Track Order Button
                    GestureDetector(
                      onTap: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => EcomBottomBarView(),
                          ),
                          (route) => false,
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 0,
                          vertical: 16,
                        ),
                        decoration: BoxDecoration(
                          color: AppColor.black,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            FadeInLeftBig(
                              child: SvgPicture.string(SvgCodes.activeHomeSvg),
                            ),
                            SizedBox(width: Responsive.width * 3),
                            Text(
                              "Back to Home",
                              style: TextStyle(
                                color: AppColor.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                fontFamily: GoogleFonts.urbanist().fontFamily,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  String addDaysAndFormat(DateTime inputDate) {
    // Add 7 days to the input date
    DateTime newDate = inputDate.add(const Duration(days: 7));

    // Format the new date as "dd-MM-yyyy"
    String formattedDate = DateFormat('dd-MM-yyyy').format(newDate);

    return formattedDate;
  }

  Widget _buildInfoColumn(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontFamily: GoogleFonts.urbanist().fontFamily,
            fontWeight: FontWeight.w800,
            fontSize: 18,
            color: AppColor.black,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontFamily: GoogleFonts.urbanist().fontFamily,
            color: AppColor.black.withOpacity(.4),
            fontWeight: FontWeight.w300,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
