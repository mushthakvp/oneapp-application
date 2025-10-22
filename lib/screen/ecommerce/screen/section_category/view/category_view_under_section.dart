import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../const/colors.dart';
import '../../../../../const/common_widgets.dart';
import '../../../../../const/responsive.dart';
import '../../categories/model/get_product_model.dart';
import '../../product_listing/controller/product_listing_controller.dart';
import '../../product_listing/view/product_listing.dart';
import '../controller/section_category_controller.dart';

class CategoryViewUnderSection extends StatefulWidget {
  const CategoryViewUnderSection({
    super.key,
    required this.title,
    required this.id,
  });
  final String title, id;
  @override
  State<CategoryViewUnderSection> createState() => _CategoryViewUnderSectionState();
}

class _CategoryViewUnderSectionState extends State<CategoryViewUnderSection> {
  final controller = Get.put(SectionCategoryController());

  @override
  initState() {
    super.initState();
    controller.getCategoryBySection(
      sectionId: widget.id,
      context: context,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: controller,
      id: 'isCategoryLoading',
      builder: (obj) {
        return Skeletonizer(
          enabled: obj.isCategoryLoading,
          child: Scaffold(
            backgroundColor: AppColor.white,
            appBar: AppBar(
              centerTitle: false,
              backgroundColor: AppColor.white,
              leading: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Container(
                  height: 36,
                  width: 36,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: AppColor.black,
                      width: .2,
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_back,
                    size: 18,
                    color: Colors.black,
                  ),
                ),
              ),
              title: Text(
                widget.title,
                style: const TextStyle(
                  color: AppColor.black,
                  fontSize: 18,
                ),
              ),
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  text(
                    text: "${widget.title} Essentials by Category",
                    size: Responsive.text * 4,
                    color: AppColor.black.withOpacity(.8),
                    fontWeight: FontWeight.w500,
                  ),
                  const SizedBox(height: 16),
                  CustomStaggeredGrid(
                    sectionId: widget.id,
                    categories: obj.getCategoryModel?.categories ?? [],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class CustomStaggeredGrid extends StatelessWidget {
  final List<Category> categories;
  final String sectionId;
  const CustomStaggeredGrid({
    super.key,
    required this.categories,
    required this.sectionId,
  });

  @override
  Widget build(BuildContext context) {
    return StaggeredGrid.count(
      crossAxisCount: 4,
      mainAxisSpacing: 4,
      crossAxisSpacing: 4,
      children: List.generate(
        categories.length,
        (index) {
          final item = categories[index];
          final height = 100 + (index % 4) * 60.0;
          switch (index % 6) {
            case 0:
            case 1:
              return StaggeredGridTile.count(
                crossAxisCellCount: 2,
                mainAxisCellCount: 2,
                child: _GridItem(
                  height: height,
                  item: item,
                  sectionId: sectionId,
                ),
              );
            case 2:
              return StaggeredGridTile.count(
                crossAxisCellCount: 4,
                mainAxisCellCount: 2,
                child: _GridItem(
                  height: height,
                  item: item,
                  sectionId: sectionId,
                ),
              );
            case 3:
            case 4:
              return StaggeredGridTile.count(
                crossAxisCellCount: 2,
                mainAxisCellCount: 2,
                child: _GridItem(
                  height: height,
                  item: item,
                  sectionId: sectionId,
                ),
              );
            case 5:
              return StaggeredGridTile.count(
                crossAxisCellCount: 4,
                mainAxisCellCount: 1,
                child: _GridItem(
                  height: height,
                  item: item,
                  sectionId: sectionId,
                ),
              );
            default:
              return Container();
          }
        },
      ),
    );
  }
}

class _GridItem extends StatelessWidget {
  final double height;
  final Category item;
  final String sectionId;

  const _GridItem({
    required this.height,
    required this.item,
    required this.sectionId,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        final productController = Get.put(EcomProductListingController());
        productController.clearAllParams();
        productController.setSection(sectionId, context);
        Navigator.of(context).push(MaterialPageRoute(
          builder: (context) => const ProductListingView(
            title: '',
          ),
        ));
        productController.clearAllVariables();
        productController.clearAllFilter();
        productController.getFilterViewData(
          context: context,
          sectionId: sectionId,
        );
      },
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Stack(
          children: [
            ShaderMask(
              shaderCallback: (bounds) {
                return LinearGradient(
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.2),
                    Colors.black.withOpacity(0.4),
                    Colors.black.withOpacity(0.6),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.2, 0.55, 0.6, 1.0],
                ).createShader(bounds);
              },
              blendMode: BlendMode.darken,
              child: Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: CachedNetworkImageProvider(
                      item.image ?? '',
                    ),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            Positioned(
              bottom: 8,
              left: 8,
              child: Text(
                item.name ?? '',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: CircleAvatar(
                backgroundColor: AppColor.appPrimary,
                child: Transform.rotate(
                  angle: -pi / 4,
                  child: Icon(
                    Icons.arrow_forward_rounded,
                    color: Colors.white,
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

class CategoryModel {
  final String? name;
  final String? image;

  CategoryModel({this.name, this.image});
}
