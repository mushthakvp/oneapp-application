import 'package:custom_rating_bar/custom_rating_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/instance_manager.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/responsive.dart';
import '../controller/over_view_controller.dart';
import 'widget/review_listing_widget.dart';

class ReviewsListingView extends StatefulWidget {
  final String productId;
  const ReviewsListingView({super.key, required this.productId});

  @override
  State<ReviewsListingView> createState() => _ReviewsListingViewState();
}

class _ReviewsListingViewState extends State<ReviewsListingView> {
  final controller = Get.put(EcomOverViewController());

  final ScrollController _scrollControllerOne = ScrollController();

  @override
  void initState() {
    super.initState();
    controller.clearAllVariables();
    controller.getProductReviewByProductIdFunction(context: context, id: widget.productId);
    _setupScrollController();
  }

  void _setupScrollController() {
    _scrollControllerOne.addListener(() {
      if (_scrollControllerOne.position.pixels == _scrollControllerOne.position.maxScrollExtent) {
        // Load more data when reaching the bottom
        if (!controller.isLoading && controller.hasMoreData) {
          controller.getProductReviewByProductIdFunction(context: context, id: widget.productId, isLoadMore: true);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: AppBar(
        backgroundColor: AppColor.white,
        title: const Text("Reviews"),
      ),
      body: GetBuilder(
          id: 'isReviewLoading',
          init: controller,
          builder: (obj) {
            return Skeletonizer(
              enabled: controller.isReviewLoading,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Responsive.width * 4.5,
                ),
                child: Column(
                  children: [
                    SizedBox(height: Responsive.height * 1),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColor.grey,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: Responsive.width * 4,
                        vertical: Responsive.height * 2,
                      ),
                      child: Row(
                        children: [
                          const RatingBar.readOnly(
                            size: 25,
                            isHalfAllowed: true,
                            alignment: Alignment.center,
                            filledIcon: Icons.star,
                            halfFilledIcon: Icons.star_half,
                            emptyIcon: Icons.star_border,
                            initialRating: 4.5,
                          ),
                          SizedBox(width: Responsive.width * 1),
                          Text(
                            "${obj.getReviewModel.rating?.toStringAsFixed(2) ?? 0} (${obj.getReviewModel.total ?? 0} Reviews)",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              fontFamily: GoogleFonts.urbanist().fontFamily,
                              color: AppColor.black,
                            ),
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: Responsive.height * 2),
                    Expanded(
                      child: ListView.separated(
                        itemCount: obj.reviewList.length,
                        shrinkWrap: true,
                        controller: _scrollControllerOne,
                        itemBuilder: (context, index) {
                          return ReviewListingWidget(
                            name: obj.reviewList[index].userId?.name ?? '',
                            date: DateFormat('MM/dd/yyyy').format(obj.reviewList[index].createdAt ?? DateTime.now()),
                            description: obj.reviewList[index].reviewText ?? '',
                            image: obj.reviewList[index].userId?.profileImage ?? '',
                            rating: obj.reviewList[index].rating?.toStringAsFixed(2) ?? '',
                          );
                        },
                        separatorBuilder: (context, index) {
                          return SizedBox(height: Responsive.height * 2);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
    );
  }
}
