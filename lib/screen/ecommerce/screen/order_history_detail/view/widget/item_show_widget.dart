import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/common_widgets.dart';
import '../../../../../../const/responsive.dart';
import '../../../order_history/controller/order_history_controller.dart';
import '../../controller/order_history_detail_controller.dart';
import '../order_history_detail_view.dart';

class ItemShowWidget extends StatelessWidget {
  const ItemShowWidget({
    super.key,
    required this.widget,
    required this.orderControllers,
    required this.controller,
  });

  final OrderHistoryDetailView widget;
  final OrderHistoryController orderControllers;
  final OrderHistoryDetailController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.width * 3,
        vertical: Responsive.height * 1.5,
      ),
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: AppColor.black,
          width: .2,
        ),
      ),
      child: Row(
        children: [
          CachedImage(
            imageUrl: controller.getOrderDetailsModel.order?.images?[0] ?? '',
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
                  controller.getOrderDetailsModel.order?.productName ?? '',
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
                    greyContainer(controller.getOrderDetailsModel.order?.orderStatus ?? ''),
                    greyContainer('Qty : ${controller.getOrderDetailsModel.order?.quantity ?? 0}'),
                    const Spacer(),
                    Text(
                      "RS ${controller.getOrderDetailsModel.order?.offerPrice ?? ''}",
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
        ],
      ),
    );
  }

  Container greyContainer(String data, {Color? textColor}) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: AppColor.grey,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        data,
        style: TextStyle(
          fontSize: 12,
          color: textColor ??
              orderControllers.orderStatusColor(
                status: controller.getOrderDetailsModel.order?.orderStatus ?? '',
              ),
          fontWeight: FontWeight.w600,
          fontFamily: GoogleFonts.urbanist().fontFamily,
        ),
      ),
    );
  }
}
