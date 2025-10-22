import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/instance_manager.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../const/responsive.dart';
import '../../../home/view/widgets/ecom_product_card.dart';
import '../../../over_view/view/ecom_over_view.dart';
import '../../controller/ecom_search_controller.dart';

class EcomSearchProductList extends StatefulWidget {
  const EcomSearchProductList({super.key});

  @override
  State<EcomSearchProductList> createState() => _EcomSearchProductListState();
}

class _EcomSearchProductListState extends State<EcomSearchProductList> {
  final controller = Get.put(EcomSearchController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: controller,
      id: 'isSearchLoading',
      builder: (obj) {
        return Skeletonizer(
          enabled: obj.isSearchLoading,
          enableSwitchAnimation: obj.isSearchLoading,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: (Responsive.height / Responsive.width) * .29,
                ),
                itemCount: obj.searchProductList.length,
                itemBuilder: (context, index) {
                  final item = obj.searchProductList[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => EcomOverView(
                          id: item.id ?? '',
                        ),
                      ));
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
              Visibility(
                visible: obj.isSearchLoading && !obj.hasMoreData,
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
