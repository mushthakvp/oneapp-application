// ignore_for_file: deprecated_member_use

import 'dart:developer' as dev;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:oneapp/const/sized_box.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/common_widgets.dart';
import '../../../../../../const/responsive.dart';
import '../../../const/maintenance_view.dart';
import '../../../const/svg_images.dart';
import '../../notification/view/ecom_notification_view.dart';
import '../../over_view/view/ecom_over_view.dart';
import '../../product_listing/controller/product_listing_controller.dart';
import '../../product_listing/view/product_listing.dart';
import '../../profile/controller/profile_controller.dart';
import '../../search/view/search_view.dart';
import '../../section_category/view/category_view_under_section.dart';
import '../controller/ecom_home_controller.dart';
import 'widgets/brand_card.dart';
import 'widgets/carousal_widget_home.dart';
import 'widgets/ecom_home_location.dart';
import 'widgets/ecom_product_card.dart';
import 'widgets/home_category_card.dart';
import 'widgets/location_error_view.dart';
import 'widgets/top_selling_product_card.dart';

class EcomHomeView extends StatefulWidget {
  const EcomHomeView({super.key});

  @override
  State<EcomHomeView> createState() => _EcomHomeViewState();
}

class _EcomHomeViewState extends State<EcomHomeView>
    with WidgetsBindingObserver {
  final controller = Get.put(EcomHomeController());
  final profileController = Get.put(EcomUserProfileController());
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    dev.log("EcomHomeView: initState called");
    controller.clearVariables();

    // Add observer
    WidgetsBinding.instance.addObserver(this);

    // Set status bar color
    _setStatusBarColor();

    // Use Future.delayed to avoid calling during build
    Future.delayed(Duration.zero, () {
      dev.log("EcomHomeView: Calling checkLocationPermission after delay");
      controller.checkLocationPermission();
    });
  }

  void _setStatusBarColor() {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: AppColor.primaryColor.withOpacity(
          0.05,
        ), // Match container color
        statusBarIconBrightness:
            Brightness.dark, // For Android: dark icons on light background
        statusBarBrightness:
            Brightness.light, // For iOS: light status bar on dark background
      ),
    );
  }

  @override
  void dispose() {
    // Remove observer
    WidgetsBinding.instance.removeObserver(this);
    scrollController.dispose();
    // Reset status bar color if needed
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
    );
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Reset status bar color when app is resumed
      _setStatusBarColor();
      // Add a delay to prevent multiple rapid calls
      Future.delayed(Duration(seconds: 1), () {
        if (controller.locationPermissionDenied.value) {
          controller.checkLocationPermission();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: controller,
      builder: (obj) {
        // Show location error view if permission is denied
        if (obj.locationPermissionDenied.value) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: LocationErrorView(
              errorMessage: obj.errorMessage.value,
              isLocationError: true,
              onRetry: () => obj.checkLocationPermission(),
              onOpenSettings: () => obj.openAppSettings(),
            ),
          );
        }

        // Show API error view
        if (obj.isApiError.value) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: LocationErrorView(
              errorMessage: obj.errorMessage.value.isNotEmpty
                  ? obj.errorMessage.value
                  : 'Our team is working hard to improve your experience. Please check back soon!',
              isLocationError: false,
              onRetry: () => obj.retryLocationAndData(context),
            ),
          );
        }

        // Define the container background color
        final containerBackgroundColor = AppColor.primaryColor;

        return Scaffold(
          backgroundColor: Colors.white,
          // Set the Scaffold extendBodyBehindAppBar to true for seamless status bar
          extendBodyBehindAppBar: true,
          appBar: PreferredSize(
            preferredSize: Size.zero,
            child: AppBar(
              backgroundColor: containerBackgroundColor,
              systemOverlayStyle: SystemUiOverlayStyle(
                statusBarColor: containerBackgroundColor,
                statusBarIconBrightness: Brightness.dark,
                statusBarBrightness: Brightness.light,
              ),
            ),
          ),
          body: obj.isApiError.value
              ? const MaintenanceView(
                  image:
                      'https://res.cloudinary.com/dbcwetg1q/image/upload/v1730991184/onefreezone/8a50f4959d713c162c874b34254316fa.gif.gif',
                  subtitle:
                      'Our team is working hard to improve your experience. Please check back soon!',
                  title: 'We\'re Undergoing Maintenance',
                )
              : Skeletonizer(
                  enabled: obj.isLoading.value,
                  enableSwitchAnimation: obj.isLoading.value,
                  child: Column(
                    children: [
                      // Fixed Container with bottom radius
                      Container(
                        decoration: BoxDecoration(
                          color: containerBackgroundColor,
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(20),
                            bottomRight: Radius.circular(20),
                          ),
                        ),
                        padding: EdgeInsets.only(
                          bottom: 16,
                          top: MediaQuery.of(context).padding.top,
                        ),
                        child: Column(
                          children: [
                            // Logo and notification
                            Padding(
                              padding: horizontalCommonPadding(),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Image.asset(
                                    'assets/images/appLogo.png',
                                    height: 88,
                                    // width: 150,
                                  ),
                                  // commonActions(
                                  //   SvgCodes.notificationWithBadgeSvg,
                                  // ),
                                ],
                              ),
                            ),
                            // SizeBoxH(Responsive.height * 4),
                            // Location widget
                            Padding(
                              padding: horizontalCommonPadding(),
                              child: EcomHomeLocation(controller: obj),
                            ),
                            SizeBoxH(Responsive.height * 1.2),
                            // Search bar
                            Padding(
                              padding: horizontalCommonPadding(),
                              child: buildCommonTextFormField(
                                bgColor: Colors.white,
                                hintText: "Find You Needed....",
                                borderColor: AppColor.black.withOpacity(.1),
                                readOnly: true,
                                keyboardType: TextInputType.number,
                                textInputAction: TextInputAction.next,
                                controller: TextEditingController(),
                                context: context,
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const EcomSearchView(),
                                    ),
                                  );
                                },
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 0,
                                ),
                                prefixIcon: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: SvgPicture.string(
                                    SvgCodes.searchSvg,
                                    width: 20,
                                    height: 20,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Scrollable content
                      Expanded(
                        child: SingleChildScrollView(
                          controller: scrollController,
                          padding: horizontalCommonPadding(),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (obj.banners.isEmpty) SizeBoxH(10),
                              if (obj.banners.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(
                                    top: 16.0,
                                    bottom: 16,
                                  ),
                                  child: CarousalEcomHome(
                                    controller: controller,
                                  ),
                                ),
                              GridView.builder(
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 5,
                                      mainAxisSpacing: 16,
                                      crossAxisSpacing: 16,
                                      childAspectRatio:
                                          (Responsive.height /
                                              Responsive.width) *
                                          .26,
                                    ),
                                padding: EdgeInsets.zero,
                                physics: const NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemCount: obj.category.length,
                                itemBuilder: (context, index) {
                                  return GestureDetector(
                                    onTap: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (context) {
                                            return CategoryViewUnderSection(
                                              title:
                                                  obj.category[index].name ??
                                                  '',
                                              id: obj.category[index].id ?? '',
                                            );
                                          },
                                        ),
                                      );
                                    },
                                    child: EcomHomeCategory(
                                      image: obj.category[index].image ?? '',
                                      title: obj.category[index].name ?? '',
                                    ),
                                  );
                                },
                              ),
                              if (obj.popularProducts.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16.0,
                                  ),
                                  child: header('Popular Products'),
                                ),
                              if (obj.popularProducts.isNotEmpty)
                                GridView.builder(
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2,
                                        mainAxisSpacing: 16,
                                        crossAxisSpacing: 16,
                                        childAspectRatio:
                                            Responsive.height * 0.077,
                                      ),
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  padding: EdgeInsets.zero,
                                  itemCount: obj.popularProducts.length,
                                  itemBuilder: (context, index) {
                                    final item = obj.popularProducts[index];
                                    return GestureDetector(
                                      onTap: () {
                                        Navigator.of(context).push(
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                EcomOverView(id: item.id ?? ''),
                                          ),
                                        );
                                      },
                                      child: EcomProductCard(
                                        description: item.description ?? "",
                                        image: item.images?[0] ?? "",
                                        offerPrice: item.offerPrice.toString(),
                                        price: item.price.toString(),
                                        title: item.name ?? "",
                                      ),
                                    );
                                  },
                                ),
                              if (obj.topBrands.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16.0,
                                  ),
                                  child: header('Top Brands'),
                                ),
                              if (obj.topBrands.isNotEmpty)
                                Padding(
                                  padding: horizontalCommonPadding(),
                                  child: GridView.builder(
                                    gridDelegate:
                                        const SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 4,
                                          mainAxisSpacing: 16,
                                          crossAxisSpacing: 16,
                                          childAspectRatio: .6,
                                        ),
                                    padding: EdgeInsets.zero,
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount: obj.topBrands.length,
                                    itemBuilder: (context, index) {
                                      return GestureDetector(
                                        onTap: () {
                                          final controller = Get.put(
                                            EcomProductListingController(),
                                          );
                                          controller.setBrand(
                                            obj.topBrands[index].id ?? '',
                                            context,
                                          );
                                          Navigator.of(context).push(
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  ProductListingView(
                                                    title:
                                                        obj
                                                            .topBrands[index]
                                                            .name ??
                                                        '',
                                                  ),
                                            ),
                                          );

                                          controller.getFilterViewData(
                                            context: context,
                                            brandId:
                                                obj.topBrands[index].id ?? '',
                                          );
                                        },
                                        child: BrandCard(
                                          image:
                                              obj.topBrands[index].image ?? '',
                                          title:
                                              obj.topBrands[index].name ?? '',
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              if (obj.topSellingProducts.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                  ),
                                  child: header('Top Selling Products'),
                                ),
                              if (obj.topSellingProducts.isNotEmpty)
                                GridView.builder(
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2,
                                        mainAxisSpacing: 16,
                                        crossAxisSpacing: 16,
                                        childAspectRatio: .5,
                                      ),
                                  padding: EdgeInsets.zero,
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: obj.topSellingProducts.length,
                                  itemBuilder: (context, index) {
                                    final item = obj.topSellingProducts[index];
                                    return GestureDetector(
                                      onTap: () {
                                        Navigator.of(context).push(
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                EcomOverView(id: item.id ?? ''),
                                          ),
                                        );
                                      },
                                      child: TopSellingProductCard(
                                        description: item.description ?? "",
                                        productImage: item.images?[0] ?? "",
                                        offerPrice: item.offerPrice.toString(),
                                        price: item.price.toString(),
                                        title: item.name ?? "",
                                      ),
                                    );
                                  },
                                ),
                              SizedBox(
                                height: 100,
                                width: Responsive.width * 100,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
        );
      },
    );
  }

  EdgeInsets horizontalCommonPadding() =>
      const EdgeInsets.symmetric(horizontal: 16.0);

  Widget header(String title) {
    return text(
      text: title,
      size: 18,
      color: AppColor.black,
      fontWeight: FontWeight.w600,
    );
  }

  Widget commonActions(String svg) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const EcomNotificationView()),
        );
      },
      child: Container(
        height: 30,
        width: 30,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: AppColor.white.withOpacity(.1)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.string(
              svg,
              color: AppColor.white,
              width: 16,
              height: 15,
            ),
          ],
        ),
      ),
    );
  }
}
