import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/responsive.dart';
import '../../../../const/svg_images.dart';
import '../../controller/over_view_controller.dart';

class CustomImageCarousel extends StatefulWidget {
  final bool isWishList;
  final List<String> images;
  final Size size;
  final EcomOverViewController controller;
  final Duration autoScrollDuration;

  const CustomImageCarousel({
    super.key,
    required this.images,
    required this.isWishList,
    required this.controller,
    this.size = const Size(double.infinity, 200),
    this.autoScrollDuration = const Duration(seconds: 3),
  });

  @override
  State<CustomImageCarousel> createState() => _CustomImageCarousel();
}

class _CustomImageCarousel extends State<CustomImageCarousel> {
  int _currentPage = 0;
  late PageController _pageController;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _pageController.addListener(_pageListener);
    _startAutoScroll();
  }

  void _pageListener() {
    int next = _pageController.page!.round();
    if (_currentPage != next) {
      setState(() {
        _currentPage = next;
      });
    }
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(widget.autoScrollDuration, (timer) {
      if (_currentPage < widget.images.length - 1) {
        _pageController.nextPage(
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeIn,
        );
      } else {
        _pageController.animateToPage(
          0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeIn,
        );
      }
    });
  }

  @override
  void dispose() {
    _pageController.removeListener(_pageListener);
    _pageController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: widget.size.width,
          height: widget.size.height,
          child: PageView.builder(
            controller: _pageController,
            itemCount: widget.images.length,
            itemBuilder: (context, index) {
              return CachedNetworkImage(
                imageUrl: widget.images[index],
                fit: BoxFit.cover,
                imageBuilder: (context, imageProvider) => Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: imageProvider,
                      fit: BoxFit.cover,
                    ),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 1),
        Padding(
          padding: EdgeInsets.only(left: Responsive.width * 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: 35,
                width: 35,
                decoration: BoxDecoration(
                  color: AppColor.lightPrimaryColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    '${_currentPage + 1}/${widget.images.length}',
                    style: const TextStyle(
                      color: AppColor.primaryColor,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  widget.images.length,
                  (index) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2.0),
                    width: 30,
                    height: 4,
                    decoration: BoxDecoration(
                      color: _currentPage == index ? AppColor.primaryColor : Colors.grey.withOpacity(.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  widget.controller.productWishListActionFunction(context: context);
                },
                icon: CircleAvatar(
                  radius: 18,
                  backgroundColor: AppColor.lightPrimaryColor,
                  child: SvgPicture.string(
                    widget.isWishList ? SvgCodes.wishSvg : SvgCodes.heartIcon,
                    color: AppColor.primaryColor,
                    height: 16,
                  ),
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
}
