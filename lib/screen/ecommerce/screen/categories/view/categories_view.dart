import 'package:animate_do/animate_do.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../const/colors.dart';
import '../../../../../const/responsive.dart';
import '../../../const/maintenance_view.dart';
import '../../product_listing/controller/product_listing_controller.dart';
import '../../product_listing/view/product_listing.dart';
import '../controller/get_categories_controller.dart';

class CategoriesView extends StatefulWidget {
  const CategoriesView({super.key});

  @override
  State<CategoriesView> createState() => _CategoriesViewState();
}

class _CategoriesViewState extends State<CategoriesView> {
  late final GetCategoriesController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(GetCategoriesController());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getSections(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<GetCategoriesController>(
      init: controller,
      id: "isSectionLoading",
      builder: (controller) {
        return Scaffold(
          backgroundColor: AppColor.white,
          appBar: _buildAppBar(),
          body: Skeletonizer(
            enabled: controller.isLoading,
            child: controller.getSectionModel?.sections?.isEmpty ?? true
                ? const MaintenanceView(
                    image: 'https://res.cloudinary.com/fouvtycloud/image/upload/v1731466370/Gif_Categories_cuzdej.gif',
                    subtitle: 'We are not able to fetch categories at the moment. Please try again later.',
                    title: 'Oops!',
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSectionsPanel(controller),
                      _buildCategoriesPanel(controller),
                    ],
                  ),
          ),
        );
      },
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColor.white,
      automaticallyImplyLeading: false,
      centerTitle: false,
      title: Text(
        "All Categories",
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: AppColor.black,
          fontFamily: GoogleFonts.urbanist().fontFamily,
        ),
      ),
    );
  }

  Widget _buildSectionsPanel(GetCategoriesController controller) {
    return Container(
      width: Responsive.width * 35,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff1c1c84).withOpacity(0.03), Color(0xffFFFFFF).withOpacity(0.3)],
          stops: [0, 0.5],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: GetBuilder<GetCategoriesController>(
        id: "isSectionLoading",
        builder: (controller) {
          if (controller.getSectionModel?.sections == null) {
            return const SizedBox.shrink();
          }
          return Skeletonizer(
            enabled: controller.isLoading,
            child: ListView.separated(
              padding: EdgeInsets.zero,
              itemCount: controller.getSectionModel?.sections?.length ?? 0,
              separatorBuilder: (context, index) => _buildSectionDivider(controller, index),
              itemBuilder: (context, index) => _buildSectionItem(controller, index),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionDivider(GetCategoriesController controller, int index) {
    return Divider(
      height: 0,
      thickness: 0.5,
      indent: controller.sectionTapIndex == index ? 0 : 20,
      endIndent: controller.sectionTapIndex == index ? 0 : 20,
      color: AppColor.black.withOpacity(0.1),
    );
  }

  Widget _buildSectionItem(GetCategoriesController controller, int index) {
    final section = controller.getSectionModel?.sections?[index];
    if (section == null) return const SizedBox();

    return InkWell(
      onTap: () => controller.onSectionTap(index, context),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 8),
        color: controller.sectionTapIndex == index ? AppColor.white : Colors.transparent,
        child: Column(
          children: [
            _buildSectionImage(section.image ?? ""),
            const SizedBox(height: 5),
            Text(
              section.name ?? "",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColor.black,
                fontFamily: GoogleFonts.urbanist().fontFamily,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoriesPanel(GetCategoriesController controller) {
    return Expanded(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCategoriesSection(controller),
              if (controller.selectedCategoryName.isNotEmpty) _buildSubCategoriesSection(controller),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoriesSection(GetCategoriesController controller) {
    return GetBuilder<GetCategoriesController>(
      id: "isCategoryLoading",
      builder: (controller) {
        return Skeletonizer(
          enabled: controller.isCategoryLoading,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Visibility(
                visible: controller.getCategoryModel?.categories?.isEmpty == false,
                child: FadeInLeftBig(
                  child: Text(
                    controller.getSectionModel?.sections?[controller.sectionTapIndex].name ?? "",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColor.primaryColor,
                      fontFamily: GoogleFonts.urbanist().fontFamily,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Visibility(
                visible: controller.getCategoryModel?.categories?.isEmpty == false,
                child: _buildSectionTitle("Categories"),
              ),
              const SizedBox(height: 20),
              _buildCategoriesGrid(controller),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSubCategoriesSection(GetCategoriesController controller) {
    return GetBuilder<GetCategoriesController>(
      id: "isSubCategoryLoading",
      builder: (controller) {
        return Skeletonizer(
          enabled: controller.isSubCategoryLoading,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),
              Visibility(
                visible: controller.getSubCategoryModel.subCategories?.isEmpty == false,
                child: FadeInLeft(
                  child: Text(
                    controller.selectedCategoryName,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColor.primaryColor,
                      fontFamily: GoogleFonts.urbanist().fontFamily,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Visibility(
                visible: controller.getSubCategoryModel.subCategories?.isEmpty == false,
                child: _buildSectionTitle("Sub Categories"),
              ),
              const SizedBox(height: 20),
              _buildSubCategoriesGrid(controller),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSectionTitle(String title) {
    return FadeInLeft(
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: AppColor.black.withOpacity(0.4),
          fontFamily: GoogleFonts.urbanist().fontFamily,
        ),
      ),
    );
  }

  Widget _buildSectionImage(String imageUrl) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColor.black.withOpacity(.1)),
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColor.black.withOpacity(.1)),
          image: DecorationImage(
            image: CachedNetworkImageProvider(
              imageUrl,
              errorListener: (_) {},
            ),
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }

  Widget _buildCategoriesGrid(GetCategoriesController controller) {
    if (controller.getCategoryModel?.categories == null) {
      return const SizedBox();
    }

    return GridView.builder(
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: controller.getCategoryModel?.categories?.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: (Responsive.height / Responsive.width) * .29,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) => _buildCategoryItem(controller, index),
    );
  }

  Widget _buildCategoryItem(GetCategoriesController controller, int index) {
    final category = controller.getCategoryModel?.categories?[index];
    if (category == null) return const SizedBox();

    return GestureDetector(
      onTap: () {
        controller.clearAllVariables();
        controller.setSelectedCategoryNameFn(category.name ?? "");
        controller.getSubCategoryByCategory(
          context: context,
          id: category.id ?? "",
        );
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FadeInDownBig(
            child: CircleAvatar(
              radius: 28,
              backgroundColor: AppColor.white,
              child: CircleAvatar(
                radius: 26,
                backgroundColor: AppColor.white,
                backgroundImage: CachedNetworkImageProvider(
                  category.image ?? "",
                  errorListener: (_) {},
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          FadeInDownBig(
            child: Text(
              category.name ?? "",
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColor.black.withOpacity(0.8),
                fontFamily: GoogleFonts.urbanist().fontFamily,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubCategoriesGrid(GetCategoriesController controller) {
    if (controller.getSubCategoryModel.subCategories == null) {
      return const SizedBox();
    }

    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: controller.getSubCategoryModel.subCategories?.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: (Responsive.height / Responsive.width) * .30,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) => _buildSubCategoryItem(controller, index),
    );
  }

  Widget _buildSubCategoryItem(GetCategoriesController controller, int index) {
    final category = controller.getSubCategoryModel.subCategories?[index];
    if (category == null) return const SizedBox();

    return GestureDetector(
      onTap: () {
        final productController = Get.put(EcomProductListingController());
        productController.setSubCategory(category.id ?? '', context);
        Navigator.of(context).push(MaterialPageRoute(
          builder: (context) => ProductListingView(
            title: category.name ?? '',
          ),
        ));
        productController.clearAllVariables();
        productController.clearAllFilter();
        productController.getFilterViewData(
          context: context,
          sectionId: controller.filterCategoryId,
        );
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FadeInDownBig(
            child: CircleAvatar(
              radius: 26,
              backgroundColor: AppColor.white,
              child: CircleAvatar(
                radius: 22,
                backgroundColor: AppColor.white,
                backgroundImage: CachedNetworkImageProvider(
                  category.image ?? "",
                  errorListener: (_) {},
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          FadeInDownBig(
            child: Text(
              category.name ?? "",
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColor.black.withOpacity(0.8),
                fontFamily: GoogleFonts.urbanist().fontFamily,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
