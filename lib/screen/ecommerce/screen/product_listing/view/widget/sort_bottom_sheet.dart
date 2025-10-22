import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:get/instance_manager.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/common_widgets.dart';
import '../../controller/product_listing_controller.dart';

class SortBottomSheet extends StatefulWidget {
  const SortBottomSheet({super.key});

  @override
  State<SortBottomSheet> createState() => _SortBottomSheetState();
}

class _SortBottomSheetState extends State<SortBottomSheet> {
  final List<String> _sortOptions = [
    'Popularity',
    'Price - Low to High',
    'Price - High to Low',
    'Newest First',
  ];
  final controller = Get.put(EcomProductListingController());

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 16),
            child: text(
              text: 'Sort by',
              size: 22,
              color: AppColor.black,
              fontWeight: FontWeight.w500,
            ),
          ),
          ...List.generate(
            _sortOptions.length,
            (index) => _buildRadioTile(_sortOptions[index]),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildRadioTile(String option) {
    return GetBuilder(
        init: controller,
        id: 'isLoading',
        builder: (objs) {
          return Container(
            margin: const EdgeInsets.only(bottom: 20),
            padding: const EdgeInsets.all(14),
            decoration:
                BoxDecoration(borderRadius: BorderRadius.circular(10), color: AppColor.primaryColor.withOpacity(.02)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                text(
                  text: option,
                  size: 22,
                  color: AppColor.black,
                  fontWeight: FontWeight.w500,
                ),
                GestureDetector(
                  onTap: () {
                    controller.setSelectedSortOptionFunction(option, context);
                    Navigator.pop(context);
                  },
                  child: Container(
                    width: 21,
                    height: 21,
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColor.primaryColor,
                        width: 1,
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: controller.tempSelectedSortOption == option
                        ? const CircleAvatar(
                            backgroundColor: AppColor.primaryColor,
                          )
                        : null,
                  ),
                ),
              ],
            ),
          );
        });
  }
}
