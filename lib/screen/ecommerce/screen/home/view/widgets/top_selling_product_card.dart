import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/common_widgets.dart';
import '../../../../../../const/responsive.dart';

class TopSellingProductCard extends StatelessWidget {
  final String productImage;
  final String title;
  final String description;
  final String price;
  final String offerPrice;
  final Widget? isWishList;
  const TopSellingProductCard({
    super.key,
    required this.productImage,
    required this.title,
    required this.description,
    required this.price,
    required this.offerPrice,
    this.isWishList,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        isWishList == null
            ? Padding(
                padding: const EdgeInsets.all(12),
                child: image(url: productImage, height: 190, width: Responsive.width * 100, radius: 6),
              )
            : Container(
                padding: const EdgeInsets.all(12),
                height: 190,
                width: Responsive.width * 100,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    image: DecorationImage(
                      image: CachedNetworkImageProvider(
                        productImage,
                      ),
                      fit: BoxFit.cover,
                    )),
                child: isWishList,
              ),
        const SizedBox(height: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            text(
              text: title,
              size: 14,
              overFlow: TextOverflow.ellipsis,
              color: AppColor.black,
              fontWeight: FontWeight.bold,
            ),
            const SizedBox(height: 4),
            text(
              text: description,
              size: 12,
              color: AppColor.black.withOpacity(.6),
              overFlow: TextOverflow.ellipsis,
              maxLines: 2,
              fontWeight: FontWeight.w400,
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                text(
                  text: "RS.$offerPrice",
                  size: 16,
                  color: AppColor.black,
                  overFlow: TextOverflow.ellipsis,
                  fontWeight: FontWeight.w600,
                ),
                text(
                  text: " $price",
                  size: 10,
                  decoration: TextDecoration.lineThrough,
                  color: AppColor.black.withOpacity(.4),
                  overFlow: TextOverflow.ellipsis,
                  fontWeight: FontWeight.w300,
                ),
              ],
            )
          ],
        ),
      ],
    );
  }
}
