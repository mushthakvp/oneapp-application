import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/responsive.dart';
import '../../controller/order_history_detail_controller.dart';
import 'order_button_widget.dart';

class CancelOrderSheet extends StatelessWidget {
  const CancelOrderSheet({
    super.key,
    required this.controller,
    required this.onCancelOrder,
    required this.refundAmount,
  });

  final OrderHistoryDetailController controller;
  final Function() onCancelOrder;
  final String refundAmount;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 10,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.center,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColor.black.withOpacity(.3),
                  borderRadius: BorderRadius.circular(10),
                ),
                height: 4,
                width: Responsive.width * 20,
              ),
            ),
            SizedBox(height: Responsive.height * 2),
            Text(
              "Cancel Order",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                fontFamily: GoogleFonts.urbanist().fontFamily,
              ),
            ),
            SizedBox(height: Responsive.height * 1),
            const Divider(),
            SizedBox(height: Responsive.height * 2),
            Text(
              "Select a reason for canceling the order",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                fontFamily: GoogleFonts.urbanist().fontFamily,
              ),
            ),
            SizedBox(height: Responsive.height * 1),
            DropdownButtonFormField(
              dropdownColor: AppColor.white,
              value: controller.selectedCancelOrderReason,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: AppColor.black.withOpacity(.5),
                    width: .3,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: AppColor.black.withOpacity(.5),
                    width: .3,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: AppColor.black.withOpacity(.5),
                    width: .3,
                  ),
                ),
              ),
              isExpanded: true,
              items: controller.cancelOrderReason.map((e) {
                return DropdownMenuItem(
                  value: e,
                  child: Text(e),
                );
              }).toList(),
              onChanged: (value) {},
              style: TextStyle(
                fontSize: 14,
                height: 1.2,
                fontWeight: FontWeight.w400,
                fontFamily: GoogleFonts.urbanist().fontFamily,
                color: AppColor.black,
              ),
            ),
            SizedBox(height: Responsive.height * 2),
            Text(
              "Write a reason for canceling the order",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                fontFamily: GoogleFonts.urbanist().fontFamily,
              ),
            ),
            SizedBox(height: Responsive.height * 1),
            TextFormField(
              onTapOutside: (event) => FocusScope.of(context).unfocus(),
              controller: controller.reviewController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: "Write a reason",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: AppColor.black.withOpacity(.5),
                    width: .3,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: AppColor.black.withOpacity(.5),
                    width: .3,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: AppColor.black.withOpacity(.5),
                    width: .3,
                  ),
                ),
              ),
              style: TextStyle(
                fontSize: 14,
                height: 1.2,
                fontWeight: FontWeight.w400,
                fontFamily: GoogleFonts.urbanist().fontFamily,
                color: AppColor.black,
              ),
            ),
            SizedBox(height: Responsive.height * 1),
            Text(
              "Your order has been canceled. You will receive a refund of $refundAmount to your original payment method within 3-4 business days. Please allow additional processing time for the refund to appear on your account.",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                fontFamily: GoogleFonts.urbanist().fontFamily,
              ),
            ),
            SizedBox(height: Responsive.height * 2),
            OrderButtonWidget(
              isLoading: false,
              onTap: () {
                Navigator.pop(context);
                onCancelOrder();
              },
              text: "Cancel Order",
            ),
            SizedBox(height: Responsive.height * 2),
          ],
        ),
      ),
    );
  }
}
