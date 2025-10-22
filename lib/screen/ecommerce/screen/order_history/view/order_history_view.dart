import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../const/colors.dart';
import '../controller/order_history_controller.dart';
import 'widget/order_history_items.dart';

class OrderHistoryView extends StatefulWidget {
  const OrderHistoryView({super.key});

  @override
  State<OrderHistoryView> createState() => _OrderHistoryViewState();
}

class _OrderHistoryViewState extends State<OrderHistoryView> {
  final controller = Get.put(OrderHistoryController());

  final ScrollController _scrollControllerOne = ScrollController();

  @override
  void initState() {
    super.initState();

    controller.clearAllVariables();
    controller.getOrderHistory(context: context);
    _setupScrollController();
  }

  void _setupScrollController() {
    _scrollControllerOne.addListener(() {
      if (_scrollControllerOne.position.pixels == _scrollControllerOne.position.maxScrollExtent) {
        // Load more data when reaching the bottom
        if (!controller.isLoading && controller.hasMoreData) {
          controller.getOrderHistory(context: context, isLoadMore: true);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
        title: const Text(
          "Orders",
          style: TextStyle(
            color: AppColor.black,
            fontSize: 18,
          ),
        ),
        actions: [
          TextButton(
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(
                horizontal: 6,
              ),
              side: const BorderSide(
                color: AppColor.black,
                width: .2,
              ),
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(6),
                ),
              ),
            ),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                ),
                builder: (context) {
                  return GetBuilder(
                      init: controller,
                      id: 'isLoading',
                      builder: (objs) {
                        return Skeletonizer(
                          enabled: objs.isLoading,
                          enableSwitchAnimation: objs.isLoading,
                          child: Container(
                            width: double.infinity,
                            decoration: const BoxDecoration(
                              color: AppColor.white,
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(20),
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Align(
                                  alignment: Alignment.center,
                                  child: Container(
                                    width: 80,
                                    height: 5,
                                    margin: const EdgeInsets.only(
                                      top: 12,
                                      bottom: 12,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColor.black.withOpacity(.1),
                                      borderRadius: BorderRadius.circular(2.5),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 15,
                                  ),
                                  child: Text(
                                    'Filter by date',
                                    style: TextStyle(
                                      color: AppColor.black,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: GoogleFonts.urbanist().fontFamily,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 15),
                                ListView.separated(
                                    shrinkWrap: true,
                                    itemBuilder: (context, index) {
                                      final item = objs.getOrderModel.availableYears?[index];
                                      return ListTile(
                                        onTap: () {
                                          controller.setYearFilter(item.toString(), context);
                                          Navigator.pop(context);
                                        },
                                        title: Text(
                                          DateTime.now().year == item
                                              ? "Current Year ${DateTime.now().year}"
                                              : item.toString(),
                                          style: const TextStyle(
                                            color: AppColor.black,
                                            fontSize: 16,
                                          ),
                                        ),
                                        trailing: const Icon(
                                          Icons.arrow_forward_ios,
                                          size: 18,
                                          color: AppColor.black,
                                        ),
                                      );
                                    },
                                    separatorBuilder: (context, index) => const SizedBox(
                                          height: 10,
                                        ),
                                    itemCount: objs.getOrderModel.availableYears?.length ?? 0),
                                const SizedBox(height: 15),
                              ],
                            ),
                          ),
                        );
                      });
                },
              );
            },
            child: const Row(
              children: [
                Text(
                  "Filter",
                  style: TextStyle(
                    color: AppColor.black,
                    fontSize: 16,
                  ),
                ),
                SizedBox(width: 1),
                Icon(
                  Icons.tune,
                  color: AppColor.black,
                  size: 16,
                ),
              ],
            ),
          ),
          const SizedBox(width: 15)
        ],
      ),
      body: OrderHistoryItems(
        controller: controller,
        scrollController: _scrollControllerOne,
      ),
    );
  }
}
