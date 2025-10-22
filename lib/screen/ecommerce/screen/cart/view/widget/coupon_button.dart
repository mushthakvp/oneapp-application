import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../const/colors.dart';

class CouponButton extends StatelessWidget {
  const CouponButton({
    super.key,
    required this.onPressed,
  });

  final Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        decoration: BoxDecoration(
          color: const Color(0xfff9f9f9),
          border: Border.all(
            color: AppColor.black.withOpacity(.3),
            width: .3,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        "Redeem Your Discount",
                        style: TextStyle(
                          fontFamily: GoogleFonts.urbanist().fontFamily,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      SizedBox(
                        height: 20,
                        width: 20,
                        child: IconButton(
                          padding: const EdgeInsets.all(0.0),
                          icon: const Icon(
                            Icons.arrow_forward_ios,
                            color: AppColor.black,
                            size: 14,
                          ),
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "Enter your code or choose a coupon to save on your order",
                    style: TextStyle(
                      fontFamily: GoogleFonts.urbanist().fontFamily,
                      fontSize: 13,
                      fontWeight: FontWeight.w300,
                      color: AppColor.black.withOpacity(.4),
                      letterSpacing: -.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
