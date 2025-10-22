import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../const/colors.dart';
import '../../../../const/maintenance_view.dart';
import '../../controller/order_history_controller.dart';
import 'order_history_sub_items.dart';

class OrderHistoryItems extends StatelessWidget {
  final ScrollController scrollController;
  const OrderHistoryItems({super.key, required this.controller, required this.scrollController});

  final OrderHistoryController controller;

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: controller,
        id: 'isLoading',
        builder: (objs) {
          return objs.isPageDataEmpty == true
              ? const MaintenanceView(
                  image: 'https://res.cloudinary.com/dsvuvx1iq/image/upload/v1735033031/ynfr3ofwswuiwbktpgkd.gif',
                  subtitle: 'Your order history will show here as soon as you make a purchase.',
                  title: 'Your Order History is Empty',
                )
              : Skeletonizer(
                  enabled: objs.isLoading,
                  enableSwitchAnimation: objs.isLoading,
                  child: ListView.builder(
                    controller: scrollController,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 15,
                    ),
                    itemCount: objs.orderList.length,
                    itemBuilder: (context, index) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppColor.black,
                            width: .2,
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(10),
                              child: Row(
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Order Placed",
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: AppColor.black.withOpacity(.5),
                                          letterSpacing: -.3,
                                          fontFamily: GoogleFonts.urbanist().fontFamily,
                                        ),
                                      ),
                                      Text(
                                        objs.orderList[index].orderDate ?? '',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: AppColor.black,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: GoogleFonts.urbanist().fontFamily,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Spacer(),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        "Order ID",
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: AppColor.black.withOpacity(.5),
                                          letterSpacing: -.3,
                                          fontFamily: GoogleFonts.urbanist().fontFamily,
                                        ),
                                      ),
                                      Text(
                                        controller.getOrderModel.orders?[index].items?[0].orderId ?? '',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: AppColor.black,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: GoogleFonts.urbanist().fontFamily,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const Divider(
                              height: 1,
                              thickness: .2,
                              color: AppColor.black,
                            ),
                            OrderHistorySubItems(
                              controller: controller,
                              index: index,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
        });
  }
}
