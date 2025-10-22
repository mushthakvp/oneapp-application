import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/instance_manager.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/common_widgets.dart';
import '../../../const/maintenance_view.dart';
import '../../../const/svg_images.dart';
import '../../filter_page/view/filter_view.dart';
import '../../home/view/widgets/top_selling_product_card.dart';
import '../../over_view/view/ecom_over_view.dart';
import '../../search/view/search_view.dart';
import '../controller/product_listing_controller.dart';
import 'widget/sort_bottom_sheet.dart';

class ProductListingView extends StatefulWidget {
  final String title;
  const ProductListingView({super.key, required this.title});

  @override
  State<ProductListingView> createState() => _ProductListingViewState();
}

class _ProductListingViewState extends State<ProductListingView> {
  final controller = Get.put(EcomProductListingController());

  final ScrollController _scrollControllerOne = ScrollController();

  @override
  void initState() {
    super.initState();

    _setupScrollController();
  }

  void _setupScrollController() {
    _scrollControllerOne.addListener(() {
      if (_scrollControllerOne.position.pixels ==
          _scrollControllerOne.position.maxScrollExtent) {
        // Load more data when reaching the bottom
        if (!controller.isLoading.value && controller.hasMoreData.value) {
          controller.getProductDataByBrand(context: context, isLoadMore: true);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      body: SafeArea(
        child: GetBuilder(
          init: controller,
          id: 'isLoading',
          builder: (obj) {
            return Skeletonizer(
              enabled: obj.isLoading.value,
              enableSwitchAnimation: obj.isLoading.value,
              // ignore: unrelated_type_equality_checks
              child: obj.isPageDataEmpty == true
                  ? const MaintenanceView(
                      image:
                          'https://s3-alpha-sig.figma.com/img/b35a/98e4/d92e8543af07811a0d315f35aa8896bf?Expires=1731888000&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=etti7sn0GRdkI9PFkbhV-DWb9fHYn6nk4RhwkcEDEXWOwcB0pty8oea939RGMDa~l7vHS-gteD-jKC1ZZ-MyiUuApu--62xDmRsRX6t803r4uUoyJz380J0aBK9aVo9VVwbQec5tmBo6TiVMMRBfSqucSH16v~KC4kw0nqa3XGrRypfJNHbXvT9-~tQLJ0txahceGKFuJ-jzaSjA8iHPozYXHz5EK-DrGrfWfyt3ndRColA5LmpRebtTvPsuBN9liAnXzWaWyueO-YjI~-RsIUK8FvEh7ASLUZa1dLHUaMhH4WczQpEqsAfak0TR5RQPYF0O8SBmFmt8btZnBt6LfA__',
                      subtitle:
                          'Browse our collection and add your favorites to keep track of them.',
                      title: 'Product is Empty',
                    )
                  : CustomScrollView(
                      controller: _scrollControllerOne,
                      slivers: [
                        SliverAppBar(
                          floating: true,
                          leading: Padding(
                            padding: const EdgeInsets.only(left: 8.0),
                            child: IconButton(
                              icon: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: AppColor.black.withOpacity(.1),
                                  ),
                                  shape: BoxShape.circle,
                                ),
                                child: CircleAvatar(
                                  backgroundColor: AppColor.transparent,
                                  radius: 20,
                                  child: SvgPicture.string(
                                    SvgCodes.backPopArrowIcon,
                                  ),
                                ),
                              ),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            ),
                          ),
                          title: text(
                            text: widget.title,
                            size: 18,
                            color: AppColor.black,
                            fontWeight: FontWeight.w400,
                          ),
                          backgroundColor: AppColor.white,
                        ),
                        SliverPersistentHeader(
                          pinned: true,
                          delegate: _StickySearchDelegate(),
                        ),
                        SliverPersistentHeader(
                          pinned: true,
                          delegate: _StickyFilterDelegate(),
                        ),
                        SliverPadding(
                          padding: const EdgeInsets.all(16),
                          sliver: SliverGrid(
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  childAspectRatio: .5,
                                  crossAxisSpacing: 16,
                                  mainAxisSpacing: 16,
                                ),
                            delegate: SliverChildBuilderDelegate((
                              context,
                              index,
                            ) {
                              final item = obj.productList[index];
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
                                  offerPrice: "${item.offerPrice ?? 0}",
                                  price: "${item.price ?? 0}",
                                  title: item.name ?? "",
                                ),
                              );
                            }, childCount: obj.productList.length),
                          ),
                        ),
                      ],
                    ),
            );
          },
        ),
      ),
    );
  }
}

class _StickySearchDelegate extends SliverPersistentHeaderDelegate {
  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: AppColor.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: buildCommonTextFormField(
        bgColor: Color(0xffFAFAFA),
        hintText: "Find You Needed....",
        borderColor: AppColor.black.withOpacity(.1),
        readOnly: true,
        keyboardType: TextInputType.number,
        textInputAction: TextInputAction.next,
        controller: TextEditingController(),
        context: context,
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const EcomSearchView()),
          );
        },
        contentPadding: const EdgeInsets.symmetric(horizontal: 0),
        prefixIcon: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SvgPicture.string(SvgCodes.searchSvg, width: 20, height: 20),
        ),
      ),
    );
  }

  @override
  double get maxExtent => 64;

  @override
  double get minExtent => 64;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      false;
}

class _StickyFilterDelegate extends SliverPersistentHeaderDelegate {
  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: AppColor.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          OutlinedButton.icon(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                ),
                builder: (context) => const SortBottomSheet(),
              );
            },
            icon: const Icon(Icons.sort),
            label: const Text('Sort'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.black,
              side: BorderSide(color: Colors.grey[300]!),
            ),
          ),
          const Spacer(),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                PageRouteBuilder(
                  pageBuilder: (context, animation, secondaryAnimation) =>
                      const FilterView(),
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) {
                        const begin = Offset(0.0, 1.0);
                        const end = Offset.zero;
                        const curve = Curves.easeInOut;
                        final tween = Tween(
                          begin: begin,
                          end: end,
                        ).chain(CurveTween(curve: curve));
                        final offsetAnimation = animation.drive(tween);
                        return SlideTransition(
                          position: offsetAnimation,
                          child: child,
                        );
                      },
                ),
              );
            },
            icon: const Icon(Icons.tune),
            label: const Text('Filter'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.black,
              side: BorderSide(color: Colors.grey[300]!),
            ),
          ),
        ],
      ),
    );
  }

  @override
  double get maxExtent => 64;

  @override
  double get minExtent => 64;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      false;
}
