import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/instance_manager.dart';

import '../../../over_view/view/ecom_over_view.dart';
import '../../../product_listing/controller/product_listing_controller.dart';
import '../../../product_listing/view/product_listing.dart';
import '../../../section_category/view/category_view_under_section.dart';
import '../../controller/ecom_home_controller.dart';

// ignore: must_be_immutable
class CarousalEcomHome extends StatefulWidget {
  final EcomHomeController controller;

  const CarousalEcomHome({
    super.key,
    required this.controller,
  });

  @override
  State<CarousalEcomHome> createState() => _CarousalEcomHomeState();
}

class _CarousalEcomHomeState extends State<CarousalEcomHome> {
  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(
        height: 160.0,
        viewportFraction: 1,
        autoPlay: true,
        enlargeCenterPage: true,
        enlargeStrategy: CenterPageEnlargeStrategy.zoom,
      ),
      items: widget.controller.getEcomHomeDataModel.banners?.map((i) {
        return GestureDetector(
          onTap: () {
            if (i.field?.toLowerCase() == 'product') {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => EcomOverView(
                  id: i.product ?? '',
                ),
              ));
            } else if (i.field?.toLowerCase() == "subcategory") {
              final productController = Get.put(EcomProductListingController());
              productController.clearAllParams();
              productController.setCategory(i.category ?? '', context);
              productController.setSubCategory(i.subCategory ?? '', context);
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => const ProductListingView(
                  title: '',
                ),
              ));
              productController.clearAllVariables();
              productController.clearAllFilter();
              productController.getFilterViewData(
                context: context,
                sectionId: i.category,
              );
            } else if (i.field?.toLowerCase() == "category") {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) {
                    return CategoryViewUnderSection(
                      title: '',
                      id: i.category ?? '',
                    );
                  },
                ),
              );
            } else {
              final productController = Get.put(EcomProductListingController());
              productController.clearAllParams();
              productController.setSection(i.section ?? '', context);
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => const ProductListingView(
                  title: '',
                ),
              ));
              productController.clearAllVariables();
              productController.clearAllFilter();
              productController.getFilterViewData(
                context: context,
                sectionId: i.category ?? '',
              );
            }
          },
          child: CachedNetworkImage(
            imageUrl: i.image ?? '',
            fit: BoxFit.cover,
            imageBuilder: (context, imageProvider) => Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: imageProvider,
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
