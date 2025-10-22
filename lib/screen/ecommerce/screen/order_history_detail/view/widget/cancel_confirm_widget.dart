import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/common_widgets.dart';
import '../../../../../../const/responsive.dart';
import 'order_button_widget.dart';

class CancelConfirmWidget extends StatelessWidget {
  const CancelConfirmWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          children: [
            const Center(
              child: CachedImage(
                imageUrl:
                    "https://res.cloudinary.com/fouvtycloud/image/upload/v1731242523/dd6ded533cdf08466118491d8402b9b7_zchp0n.gif",
                width: 120,
                height: 120,
              ),
            ),
            Positioned(
              top: 0,
              right: 0,
              child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(
                  Icons.close,
                  color: AppColor.black,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: Responsive.height * 2),
        Text(
          "Confirm Cancellation",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            fontFamily: GoogleFonts.urbanist().fontFamily,
            color: AppColor.black,
          ),
        ),
        SizedBox(height: Responsive.height * 2),
        Text(
          "Please confirm if you want to cancel this order. You won't be able to undo this action.",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            fontFamily: GoogleFonts.urbanist().fontFamily,
            color: AppColor.black,
          ),
        ),
        SizedBox(height: Responsive.height * 2),
        OrderButtonWidget(
          isLoading: false,
          onTap: () {
            Navigator.pop(context);
          },
          text: "Cancel Order",
        ),
      ],
    );
  }
}
