import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/instance_manager.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/common_widgets.dart';
import '../../../const/maintenance_view.dart';
import '../../../const/svg_images.dart';
import '../../home/view/widgets/top_selling_product_card.dart';
import '../../over_view/view/ecom_over_view.dart';
import '../controller/ecom_wish_list_controller.dart';

class EcomWishListView extends StatefulWidget {
  const EcomWishListView({super.key});

  @override
  State<EcomWishListView> createState() => _EcomWishListViewState();
}

class _EcomWishListViewState extends State<EcomWishListView> {
  final controller = Get.put(EcomWishListController());

  final ScrollController _scrollControllerOne = ScrollController();

  @override
  void initState() {
    super.initState();

    controller.clearAllVariables();
    controller.getWishlistProductData(context: context);
    _setupScrollController();
  }

  void _setupScrollController() {
    _scrollControllerOne.addListener(() {
      if (_scrollControllerOne.position.pixels == _scrollControllerOne.position.maxScrollExtent) {
        if (!controller.isLoading && controller.hasMoreData) {
          controller.getWishlistProductData(context: context, isLoadMore: true);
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
                child: SvgPicture.string(SvgCodes.backPopArrowIcon),
              ),
            ),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        centerTitle: false,
        title: text(
          text: 'Wishlist',
          size: 18,
          color: AppColor.black,
          fontWeight: FontWeight.w400,
        ),
      ),
      body: GetBuilder(
        init: controller,
        id: 'isLoading',
        builder: (obj) {
          return SingleChildScrollView(
            controller: _scrollControllerOne,
            child: Skeletonizer(
              enabled: obj.isLoading,
              enableSwitchAnimation: obj.isLoading,
              child: obj.ecomProductWishList.isEmpty
                  ? const MaintenanceView(
                      image: 'https://res.cloudinary.com/dsvuvx1iq/image/upload/v1735033148/j711ofsmte6cwszkkbld.gif',
                      subtitle: 'Browse our collection and add your favorites to keep track of them.',
                      title: 'Your Wishlist is Empty',
                    )
                  : Column(
                      children: [
                        GridView.builder(
                          padding: const EdgeInsets.all(16),
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 20,
                            crossAxisSpacing: 20,
                            childAspectRatio: .5,
                          ),
                          itemCount: obj.ecomProductWishList.length,
                          itemBuilder: (context, index) {
                            final item = obj.ecomProductWishList[index].productId;
                            return GestureDetector(
                              onTap: () {
                                Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) => EcomOverView(
                                    id: item?.id ?? '',
                                  ),
                                ));
                              },
                              child: TopSellingProductCard(
                                isWishList: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        controller.productWishListActionFunction(
                                            context: context, productId: item?.id ?? '', index: index);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(10),
                                        width: 40,
                                        height: 40,
                                        decoration: BoxDecoration(
                                          color: AppColor.transparent,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: AppColor.primaryColor,
                                            width: 2.0,
                                          ),
                                        ),
                                        child: SvgPicture.string(
                                          SvgCodes.wishSvg,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                description: item?.description ?? "",
                                productImage: item?.images?[0] ?? "",
                                offerPrice: item?.offerPrice.toString() ?? '',
                                price: item?.price.toString() ?? '',
                                title: item?.name ?? "",
                              ),
                            );
                          },
                        ),
                      ],
                    ),
            ),
          );
        },
      ),
    );
  }
}
