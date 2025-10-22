import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/common_widgets.dart';
import '../../../const/svg_images.dart';
import 'widget/notification_tile_builder.dart';

class EcomNotificationView extends StatelessWidget {
  const EcomNotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: AppBar(
        backgroundColor: AppColor.white,
        leading: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: IconButton(
            icon: Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: AppColor.black.withOpacity(.1),
                ),
                shape: BoxShape.circle,
              ),
              child: CircleAvatar(
                backgroundColor: AppColor.transparent,
                radius: 20,
                child: SvgPicture.string(SvgCodes.backPopArrowIcon),
              ),
            ),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        centerTitle: false,
        title: text(
          text: 'Notification',
          size: 18,
          color: AppColor.black,
          fontWeight: FontWeight.w400,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                        text: 'You have',
                        style: TextStyle(
                            fontFamily: GoogleFonts.urbanist().fontFamily,
                            fontWeight: FontWeight.w300,
                            color: AppColor.black.withOpacity(.4),
                            fontSize: 16)),
                    TextSpan(
                      text: ' 14 Unread',
                      style: TextStyle(
                          overflow: TextOverflow.ellipsis,
                          fontFamily: GoogleFonts.urbanist().fontFamily,
                          fontWeight: FontWeight.w300,
                          color: Color(0xffF75555),
                          fontSize: 16),
                    ),
                    TextSpan(
                      text: '  Messages',
                      style: TextStyle(
                          overflow: TextOverflow.ellipsis,
                          fontFamily: GoogleFonts.urbanist().fontFamily,
                          fontWeight: FontWeight.w300,
                          color: AppColor.black.withOpacity(.4),
                          fontSize: 16),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              dayWithCount('Today', '3'),
              const SizedBox(height: 20),
              const NotificationTileBuilder(
                listLength: 3,
              ),
              const SizedBox(height: 20),
              dayWithCount('Yesterday', '4'),
              const SizedBox(height: 20),
              const NotificationTileBuilder(
                listLength: 4,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Row dayWithCount(String day, String count) {
    return Row(
      children: [
        header(day),
        const SizedBox(width: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: Color(0xffF75555).withOpacity(.1),
          ),
          child: text(
            text: count,
            size: 16,
            color: AppColor.black,
            fontWeight: FontWeight.w400,
          ),
        )
      ],
    );
  }

  Widget header(String title) {
    return text(
      text: title,
      size: 16,
      color: AppColor.black,
      fontWeight: FontWeight.w600,
    );
  }
}
