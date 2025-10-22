import 'package:flutter/material.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/common_widgets.dart';

class EcomProductCard extends StatelessWidget {
  final String image;
  final String title;
  final String description;
  final String price;
  final String offerPrice;
  const EcomProductCard(
      {super.key,
      required this.image,
      required this.title,
      required this.description,
      required this.offerPrice,
      required this.price});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColor.black.withOpacity(.1)),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.zero,
            height: 145,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(6), topRight: Radius.circular(6)),
              image: DecorationImage(image: NetworkImage(image), fit: BoxFit.fill),
            ),
          ),
          Divider(
            height: 1,
            thickness: .15,
            color: AppColor.black.withOpacity(.4),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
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
          ),
        ],
      ),
    );
  }
}
