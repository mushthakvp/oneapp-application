import 'dart:math';

import 'package:custom_rating_bar/custom_rating_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/responsive.dart';
import '../../cart/controller/ecom_cart_controller.dart';
import '../../cart/view/my_cart_view.dart';
import '../controller/over_view_controller.dart';
import '../model/ecom_product_detail_model.dart';
import 'reviews_listing.dart';
import 'widget/brand_and_return_info_widget.dart';
import 'widget/custom_image_carousel.dart';
import 'widget/product_details.dart';
import 'widget/review_listing_widget.dart';
import 'widget/tab_bar_and_contents.dart';

class EcomOverView extends StatefulWidget {
  final String id;
  const EcomOverView({super.key, required this.id});

  @override
  State<EcomOverView> createState() => _EcomOverViewState();
}

class _EcomOverViewState extends State<EcomOverView> with SingleTickerProviderStateMixin {
  final controller = Get.find<EcomOverViewController>();
  final cartController = Get.find<EcomCartController>();
  final ScrollController _scrollController = ScrollController();
  bool showBottomSheet = false;
  bool showAppBar = false;
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    controller.getProductDetailDataFn(context: context, id: widget.id);
    controller.clearAllVariables();
    controller.getProductReviewByProductIdFunction(context: context, id: widget.id);
    _scrollController.addListener(_onScroll);
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: const Offset(0, 0),
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
      reverseCurve: Curves.easeIn,
    ));
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _onScroll() {
    double carouselHeight = Responsive.height * 50;
    double appBarHeight = Responsive.height * 60;
    if (_scrollController.hasClients) {
      bool shouldShow = _scrollController.offset > carouselHeight;
      bool shouldShowAppBar = _scrollController.offset > appBarHeight;
      if (shouldShow != showBottomSheet) {
        setState(() {
          showBottomSheet = shouldShow;
          if (shouldShow) {
            _animationController.forward();
          } else {
            _animationController.reverse();
          }
        });
      }
      if (shouldShowAppBar != showAppBar) {
        setState(() {
          showAppBar = shouldShowAppBar;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      id: 'isLoading',
      init: controller,
      builder: (obj) {
        return Skeletonizer(
          enabled: controller.isLoading,
          child: DefaultTabController(
            length: 2,
            child: Scaffold(
              backgroundColor: AppColor.white,
              body: Stack(
                children: [
                  SingleChildScrollView(
                    controller: _scrollController,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomImageCarousel(
                          controller: controller,
                          isWishList: controller.getProductDetailModel.isAddedWishList ?? false,
                          size: Size(Responsive.width * 100, Responsive.height * 70),
                          images: controller.getProductDetailModel.data?.images ?? [],
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: Responsive.width * 5,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ProductDetails(controller: controller),
                              SizedBox(height: Responsive.height * 1),
                              SizedBox(height: Responsive.height * 1),
                              TabBarAndContents(controller: controller),
                              SizedBox(height: Responsive.height * 2),
                              BrandAndReturnInfoWidget(controller: controller),
                              SizedBox(height: Responsive.height * 1),
                              GetBuilder(
                                  id: 'isReviewLoading',
                                  init: controller,
                                  builder: (obj) {
                                    return Skeletonizer(
                                      enabled: controller.isReviewLoading,
                                      enableSwitchAnimation: controller.isReviewLoading,
                                      child: obj.isReviewsEmpty == true
                                          ? const SizedBox.shrink()
                                          : Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Text(
                                                      "Reviews",
                                                      style: TextStyle(
                                                        fontSize: 16,
                                                        fontWeight: FontWeight.bold,
                                                        fontFamily: GoogleFonts.urbanist().fontFamily,
                                                      ),
                                                    ),
                                                    const Spacer(),
                                                    if (obj.reviewList.length > 1)
                                                      TextButton(
                                                        onPressed: () {
                                                          Navigator.push(
                                                            context,
                                                            MaterialPageRoute(
                                                              builder: (context) => ReviewsListingView(
                                                                productId: widget.id,
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                        child: Text(
                                                          "See All",
                                                          style: TextStyle(
                                                            fontSize: 14,
                                                            fontWeight: FontWeight.w600,
                                                            fontFamily: GoogleFonts.urbanist().fontFamily,
                                                            color: AppColor.primaryColor,
                                                          ),
                                                        ),
                                                      ),
                                                  ],
                                                ),
                                                Container(
                                                  decoration: BoxDecoration(
                                                    color: AppColor.bgWhitish,
                                                    borderRadius: BorderRadius.circular(10),
                                                  ),
                                                  padding: EdgeInsets.symmetric(
                                                    horizontal: Responsive.width * 4,
                                                    vertical: Responsive.height * 2,
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      RatingBar.readOnly(
                                                        size: 25,
                                                        isHalfAllowed: true,
                                                        alignment: Alignment.center,
                                                        filledIcon: Icons.star,
                                                        halfFilledIcon: Icons.star_half,
                                                        emptyIcon: Icons.star_border,
                                                        initialRating: obj.getReviewModel.rating ?? 0,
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
                                                ReviewListingWidget(
                                                  name: obj.getReviewModel.reviews?.first.userId?.name ?? '',
                                                  date: DateFormat('MM/dd/yyyy').format(
                                                      obj.getReviewModel.reviews?.first.createdAt ?? DateTime.now()),
                                                  description: obj.getReviewModel.reviews?.first.reviewText ?? '',
                                                  image: obj.getReviewModel.reviews?.first.userId?.profileImage ?? '',
                                                  rating:
                                                      obj.getReviewModel.reviews?.first.rating?.toStringAsFixed(2) ??
                                                          '',
                                                ),
                                              ],
                                            ),
                                    );
                                  }),
                              SizedBox(height: Responsive.height * 15),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Visibility(
                    visible: !showAppBar,
                    child: SafeArea(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          IconButton(
                            icon: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: AppColor.white.withOpacity(0.1),
                                  width: 2,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: const CircleAvatar(
                                backgroundColor: AppColor.transparent,
                                radius: 16,
                                child: Icon(
                                  Icons.arrow_back,
                                  size: 20,
                                  color: AppColor.black,
                                ),
                              ),
                            ),
                            onPressed: () {
                              Navigator.pop(context);
                            },
                          ),
                          const Spacer(),
                          IconButton(
                            icon: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: AppColor.white.withOpacity(0.2),
                                  width: 2,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: CircleAvatar(
                                backgroundColor: AppColor.transparent,
                                radius: 16,
                                child: Transform.rotate(
                                  angle: -pi / 4,
                                  child: Icon(
                                    Icons.send,
                                    size: 20,
                                    color: AppColor.black,
                                  ),
                                ),
                              ),
                            ),
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
              bottomSheet: showBottomSheet ? _buildBottomSheet(selectedSize: controller.selectedSize) : null,
            ),
          ),
        );
      },
    );
  }

  Widget _buildBottomSheet({ProductSize? selectedSize}) {
    return SlideTransition(
      position: _slideAnimation,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: Responsive.width * 5,
        ),
        height: Responsive.height * 10,
        decoration: BoxDecoration(
          color: AppColor.white,
          boxShadow: [
            BoxShadow(
              color: AppColor.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -1),
            ),
          ],
        ),
        child: Row(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Price",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    fontFamily: GoogleFonts.urbanist().fontFamily,
                    color: AppColor.black,
                  ),
                ),
                Text.rich(
                  TextSpan(
                    text: "RS.${selectedSize?.offerPrice} ",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      fontFamily: GoogleFonts.urbanist().fontFamily,
                      color: AppColor.black,
                    ),
                    children: [
                      TextSpan(
                        text: "RS.${selectedSize?.price} ",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          fontFamily: GoogleFonts.urbanist().fontFamily,
                          color: AppColor.black,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Spacer(),
            GestureDetector(
              onTap: selectedSize?.isAddedCart == false
                  ? () {
                      controller.productAddToCartFunction(context: context);
                    }
                  : () {
                      cartController.getCartDataFunction(context: context);
                      Navigator.of(context).push(
                        MaterialPageRoute(
                            builder: (context) => const MyCartView(
                                  backButton: true,
                                )),
                      );
                    },
              child: Container(
                width: Responsive.width * 40,
                height: Responsive.height * 6,
                decoration: BoxDecoration(
                  color: AppColor.primaryColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    selectedSize?.isAddedCart == true ? 'Go to Cart' : "Add to Cart",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      fontFamily: GoogleFonts.urbanist().fontFamily,
                      color: AppColor.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
