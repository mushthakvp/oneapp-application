import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:get/instance_manager.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/common_widgets.dart';
import '../../../order_history_detail/controller/order_history_detail_controller.dart';
import '../../../order_history_detail/view/order_history_detail_view.dart';
import '../../controller/order_history_controller.dart';

class OrderHistorySubItems extends StatelessWidget {
  const OrderHistorySubItems({
    super.key,
    required this.controller,
    required this.index,
  });
  final int index;
  final OrderHistoryController controller;

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: controller,
        id: 'isLoading',
        builder: (objs) {
          return Skeletonizer(
            enabled: objs.isLoading,
            enableSwitchAnimation: objs.isLoading,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(
                vertical: 10,
              ),
              itemCount: objs.orderList[index].items?.length ?? 0,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, subIndex) {
                final item = objs.orderList[index].items?[subIndex].product;
                return InkWell(
                  onTap: () {
                    final detailController = Get.put(OrderHistoryDetailController());
                    detailController.getOrderDeailsByOrderId(
                        context: context, id: objs.orderList[index].items?[subIndex].orderId ?? '');
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => OrderHistoryDetailView(
                          status: item?.status ?? '',
                        ),
                      ),
                    );
                  },
                  child: Row(
                    children: [
                      const SizedBox(width: 10),
                      CachedImage(
                        imageUrl: item?.image ?? '',
                        height: 100,
                        width: 100,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              item?.name ?? '',
                              maxLines: 2,
                              style: TextStyle(
                                fontSize: 16,
                                color: AppColor.black,
                                fontWeight: FontWeight.w600,
                                fontFamily: GoogleFonts.urbanist().fontFamily,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColor.grey,
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Text(
                                    item?.status ?? '',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: controller.orderStatusColor(
                                        status: item?.status ?? '',
                                      ),
                                      fontWeight: FontWeight.w600,
                                      fontFamily: GoogleFonts.urbanist().fontFamily,
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  "RS ${item?.offerPrice ?? 0.00}",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: AppColor.black,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: GoogleFonts.urbanist().fontFamily,
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                      const SizedBox(width: 20),
                    ],
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return const Divider(
                  height: 20,
                  thickness: .2,
                  color: AppColor.black,
                );
              },
            ),
          );
        });
  }
}
