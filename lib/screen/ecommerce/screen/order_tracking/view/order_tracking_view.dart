import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/responsive.dart';
import '../controller/order_tracking_controller.dart';
import 'widget/bouncing_circle_avatar.dart';
import 'widget/vertical_dotted_border.dart';

class OrderTrackingView extends StatefulWidget {
  final String orderId;
  const OrderTrackingView({super.key, required this.orderId});

  @override
  State<OrderTrackingView> createState() => _OrderTrackingViewState();
}

class _OrderTrackingViewState extends State<OrderTrackingView> {
  final controller = Get.put(OrderTrackingController());

  @override
  void initState() {
    controller.getOrderStatusByOrderId(context: context, id: widget.orderId);
    super.initState();
  }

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
          "Order Tracking",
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
            return Skeletonizer(
              enabled: objs.isLoading,
              enableSwitchAnimation: objs.isLoading,
              child: ListView.separated(
                itemCount: objs.getTrckingStatusModel.info?.length ?? 0,
                padding: const EdgeInsets.all(16),
                itemBuilder: (context, index) {
                  final content = controller.orderStatus[index];
                  final infoData = objs.getTrckingStatusModel.info?[index];
                  return Row(
                    children: [
                      BouncingCircleAvatar(
                        bgColor: content.color,
                        icon: SvgPicture.string(
                          content.icon,
                          height: 20,
                          width: 20,
                          color: AppColor.white,
                        ),
                      ),
                      SizedBox(width: Responsive.width * 3),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  infoData?.status ?? '',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: AppColor.black,
                                    fontFamily: GoogleFonts.urbanist().fontFamily,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  DateFormat('hh:mm a dd MMM yyyy').format(
                                    infoData?.date ?? DateTime.now(),
                                  ),
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: AppColor.black.withOpacity(.5),
                                    fontWeight: FontWeight.w500,
                                    fontFamily: GoogleFonts.urbanist().fontFamily,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: Responsive.height * .5),
                            Text(
                              "Your order has been ${infoData?.status ?? ''}",
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColor.black.withOpacity(.5),
                                fontFamily: GoogleFonts.urbanist().fontFamily,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
                separatorBuilder: (context, index) {
                  return SizedBox(
                    height: Responsive.height * 6,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: Responsive.width * 9,
                      ),
                      child: CustomPaint(
                        painter: VerticalDottedBorderPainter(
                          color: AppColor.black.withOpacity(.3),
                          dotWidth: .2,
                          dotHeight: 6.5,
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          }),
    );
  }
}
