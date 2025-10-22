import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/common_widgets.dart';
import '../../../../../../const/responsive.dart';
import '../../../const/maintenance_view.dart';
import '../../../const/svg_images.dart';
import '../../home/view/widgets/ecom_product_card.dart';
import '../../over_view/view/ecom_over_view.dart';
import '../controller/ecom_search_controller.dart';
import 'widget/ecom_drop_down_search.dart';
import 'widget/ecom_search_product_list.dart';

class EcomSearchView extends StatefulWidget {
  const EcomSearchView({super.key});

  @override
  State<EcomSearchView> createState() => _EcomSearchViewState();
}

class _EcomSearchViewState extends State<EcomSearchView> {
  final controller = Get.put(EcomSearchController());

  @override
  void initState() {
    // print(AppPref.userToken);
    controller.clearVariables();
    controller.getSearchViewData(context: context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.bgWhitish,
      appBar: AppBar(
        backgroundColor: AppColor.bgWhitish,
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
          text: 'Search',
          size: 18,
          color: AppColor.black,
          fontWeight: FontWeight.w400,
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(72),
          child: EcomDropDownSearch(),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: GetBuilder(
            init: controller,
            id: 'isLoading',
            builder: (obj) {
              return GetBuilder(
                init: controller,
                id: 'isSearched',
                builder: (obj) {
                  return obj.isSearched
                      ? const EcomSearchProductList()
                      : obj.isApiError
                          ? const MaintenanceView(
                              image:
                                  'https://res.cloudinary.com/dbcwetg1q/image/upload/v1730991184/onefreezone/8a50f4959d713c162c874b34254316fa.gif.gif',
                              subtitle: 'Our team is working hard to improve your experience. Please check back soon!',
                              title: 'We’re Undergoing Maintenance',
                            )
                          : Skeletonizer(
                              enabled: obj.isLoading,
                              enableSwitchAnimation: obj.isLoading,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  header('Popular Search '),
                                  common20height(),
                                  GridView.builder(
                                      padding: EdgeInsets.zero,
                                      physics: const NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2,
                                        mainAxisSpacing: 20,
                                        crossAxisSpacing: 20,
                                        childAspectRatio: (Responsive.height / Responsive.width) * 1.5,
                                      ),
                                      itemCount: obj.sections.length,
                                      itemBuilder: (context, index) {
                                        return commonPopularSearchWidget(
                                          obj.sections[index].image ?? '',
                                          obj.sections[index].name ?? '',
                                        );
                                      }),
                                  common20height(),
                                  header('Recommended For You'),
                                  common20height(),
                                  GridView.builder(
                                    physics: const NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      mainAxisSpacing: 16,
                                      crossAxisSpacing: 16,
                                      childAspectRatio: (Responsive.height / Responsive.width) * .26,
                                    ),
                                    itemCount: obj.recommended.length,
                                    itemBuilder: (context, index) {
                                      final item = obj.recommended[index];
                                      return GestureDetector(
                                        onTap: () {
                                          Navigator.of(context).push(
                                            MaterialPageRoute(
                                              builder: (context) => EcomOverView(
                                                id: item.id ?? '',
                                              ),
                                            ),
                                          );
                                        },
                                        child: EcomProductCard(
                                          description: item.description ?? '',
                                          image: item.images?[0] ?? '',
                                          offerPrice: item.offerPrice.toString(),
                                          price: item.price.toString(),
                                          title: item.name ?? '',
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Widget commonPopularSearchWidget(String image, String title) {
    return GestureDetector(
      onTap: () {
        controller.checkingSearch(context: context, value: title);
        FocusScope.of(context).unfocus();
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Center(
          child: Row(
            children: [
              CircleAvatar(
                radius: 15,
                backgroundColor: AppColor.transparent,
                backgroundImage: CachedNetworkImageProvider(image),
              ),
              const SizedBox(
                width: 20,
              ),
              text(
                text: title,
                size: 14,
                color: AppColor.black,
                fontWeight: FontWeight.w500,
              )
            ],
          ),
        ),
      ),
    );
  }

  SizedBox common20height() => const SizedBox(height: 20);

  Widget header(String title) {
    return text(
      text: title,
      size: 18,
      color: AppColor.black,
      fontWeight: FontWeight.w600,
    );
  }
}
