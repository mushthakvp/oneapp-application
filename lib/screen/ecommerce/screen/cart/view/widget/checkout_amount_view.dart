import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../const/colors.dart';
import '../../model/ecom_cart_model.dart';
import 'dotted_border.dart';

class CheckoutAmountView extends StatelessWidget {
  final EcomCartModel? ecomCartModel;
  const CheckoutAmountView({super.key, required this.ecomCartModel});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        amountInfo(
          title: "Subtotal",
          amount: "RS ${ecomCartModel?.subTotal?.toStringAsFixed(2)}",
          bold: false,
        ),
        if (ecomCartModel?.shippingCharge != null)
          amountInfo(
            title: "Shipping Charges",
            amount: "RS ${double.parse(ecomCartModel?.shippingCharge?.toString() ?? '0').toStringAsFixed(2)}",
            bold: false,
          ),
        amountInfo(
          title: "Tax",
          amount: "RS ${double.parse(ecomCartModel?.tax?.toString() ?? '0').toStringAsFixed(2)}",
          bold: false,
        ),
        amountInfo(
          title: "Discount",
          amount: "RS ${double.parse(ecomCartModel?.discount?.toString() ?? '0').toStringAsFixed(2)}",
          bold: false,
        ),
        amountInfo(
          title: "Coupon Discount",
          amount: "RS ${double.parse(ecomCartModel?.couponDiscount?.toString() ?? '0').toStringAsFixed(2)}",
          bold: false,
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: .3,
          width: double.infinity,
          child: CustomPaint(
            painter: DottedBorderPainter(
              color: AppColor.black.withOpacity(.3),
              dotWidth: 6.5,
              dotHeight: .2,
            ),
          ),
        ),
        const SizedBox(height: 10),
        amountInfo(
          title: "Total",
          amount: "Rs ${ecomCartModel?.total?.toStringAsFixed(2)}",
          bold: true,
        ),
      ],
    );
  }

  Widget amountInfo({required String title, required String amount, required bool bold}) {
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
              fontFamily: GoogleFonts.urbanist().fontFamily,
              fontWeight: bold ? FontWeight.bold : FontWeight.w400,
              letterSpacing: -.5,
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              color: AppColor.black,
              fontFamily: GoogleFonts.urbanist().fontFamily,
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
