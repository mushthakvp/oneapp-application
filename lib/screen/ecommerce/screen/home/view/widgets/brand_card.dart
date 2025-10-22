import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/common_widgets.dart';

class BrandCard extends StatelessWidget {
  final String image;
  final String title;
  const BrandCard({
    super.key,
    required this.image,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: EdgeInsets.zero,
          height: 84,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: AppColor.black.withOpacity(.1), strokeAlign: .5),
            image: DecorationImage(
                image: CachedNetworkImageProvider(
                  image,
                ),
                fit: BoxFit.cover),
          ),
        ),
        const SizedBox(height: 10),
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
