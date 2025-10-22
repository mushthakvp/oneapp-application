import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/common_widgets.dart';

// ignore: must_be_immutable
class EcomHomeCategory extends StatelessWidget {
  final String image;
  final String title;
  const EcomHomeCategory({super.key, required this.image, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: AppColor.white,
          child: CircleAvatar(
            radius: 28,
            backgroundColor: AppColor.white,
            backgroundImage: CachedNetworkImageProvider(
              image,
              errorListener: (_) {},
            ),
          ),
        ),
        const SizedBox(height: 8),
        text(
          text: title,
          size: 14,
          overFlow: TextOverflow.ellipsis,
          color: AppColor.black,
          fontWeight: FontWeight.w400,
        ),
      ],
    );
  }
}
