import 'package:custom_rating_bar/custom_rating_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/responsive.dart';
import '../../../../const/svg_images.dart';
import '../../controller/order_history_detail_controller.dart';
import 'order_button_widget.dart';

class ReviewContentWidget extends StatelessWidget {
  const ReviewContentWidget({
    super.key,
    required this.controller,
    required this.orderController,
  });

  final TextEditingController controller;
  final OrderHistoryDetailController orderController;
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: orderController,
        id: 'isAddingReview',
        builder: (objs) {
          return Skeletonizer(
            enabled: objs.isAddingReview,
            enableSwitchAnimation: objs.isAddingReview,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Text(
                      'Rate & Review',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        fontFamily: GoogleFonts.urbanist().fontFamily,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(
                        Icons.close,
                        color: AppColor.black,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: Responsive.height * 2),
                Text(
                  "Rating",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: GoogleFonts.urbanist().fontFamily,
                    color: AppColor.black.withOpacity(.5),
                  ),
                ),
                SizedBox(height: Responsive.height * 2),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RatingBar(
                      size: 40,
                      initialRating: 4,
                      direction: Axis.horizontal,
                      emptyIcon: Icons.star,
                      emptyColor: AppColor.black.withOpacity(.2),
                      filledIcon: Icons.star,
                      halfFilledIcon: Icons.star_half,
                      onRatingChanged: (p0) {
                        orderController.changeRating(p0);
                      },
                    ),
                  ],
                ),
                SizedBox(height: Responsive.height * 2),
                Text(
                  "Review",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: GoogleFonts.urbanist().fontFamily,
                    color: AppColor.black.withOpacity(.5),
                  ),
                ),
                SizedBox(height: Responsive.height * 2),
                TextFormField(
                  onTapOutside: (event) {
                    FocusScope.of(context).unfocus();
                  },
                  controller: controller,
                  style: TextStyle(
                    fontFamily: GoogleFonts.urbanist().fontFamily,
                    fontSize: 16,
                    color: AppColor.black.withOpacity(.5),
                  ),
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: 'Write your review',
                    hintStyle: TextStyle(
                      color: AppColor.black.withOpacity(.5),
                      fontFamily: GoogleFonts.urbanist().fontFamily,
                      fontSize: 16,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: AppColor.black.withOpacity(.6),
                        width: .3,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: AppColor.black.withOpacity(.6),
                        width: .3,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: AppColor.black.withOpacity(.6),
                        width: .3,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: Responsive.height * 2),
                Text(
                  "Add Photo",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: GoogleFonts.urbanist().fontFamily,
                    color: AppColor.black,
                  ),
                ),
                SizedBox(height: Responsive.height * 1),
                Wrap(
                  spacing: 10, // Horizontal space between items
                  runSpacing: 10, // Vertical space between lines
                  children: List.generate(
                    objs.reviewImages.length,
                    (index) => Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        image: DecorationImage(image: NetworkImage(objs.reviewImages[index]), fit: BoxFit.cover),
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(
                          color: const Color(0xffEBF0FF),
                        ),
                      ),
                      child: IconButton(
                        onPressed: () {
                          orderController.removeReviewImage(index);
                        },
                        icon: const Icon(
                          Icons.close,
                          color: AppColor.primaryColor,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () {
                    orderController.uploadMultipleImages(context: context);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(
                        color: const Color(0xffEBF0FF),
                      ),
                    ),
                    child: SvgPicture.string(SvgCodes.plusIcon),
                  ),
                ),
                SizedBox(height: Responsive.height * 2),
                OrderButtonWidget(
                  isLoading: orderController.isAddingReview,
                  onTap: () {
                    orderController.verifyReviewingFunction(context: context);
                  },
                  text: 'Submit',
                ),
              ],
            ),
          );
        });
  }
}
