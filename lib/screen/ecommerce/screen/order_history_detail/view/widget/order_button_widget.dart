import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/responsive.dart';

class OrderButtonWidget extends StatelessWidget {
  final bool isLoading;
  const OrderButtonWidget({
    super.key,
    required this.onTap,
    required this.text,
    required this.isLoading,
  });

  final Function() onTap;
  final String text;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: Responsive.height * 7,
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColor.primaryColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: isLoading
              ? const CircularProgressIndicator(
                  color: AppColor.white,
                )
              : Text(
                  text,
                  style: TextStyle(
                    color: AppColor.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    fontFamily: GoogleFonts.urbanist().fontFamily,
                  ),
                ),
        ),
      ),
    );
  }
}
