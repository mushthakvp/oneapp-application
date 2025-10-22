import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:get/instance_manager.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/common_widgets.dart';
import '../../../const/maintenance_view.dart';
import '../../../const/svg_images.dart';
import '../../add_address/controller/add_address_controller.dart';
import '../../add_address/view/add_address_view.dart';
import '../../checkout/view/widget/address_listing.dart';
import '../controller/address_controller.dart';
import '../model/ecom_address_model.dart';

class SavedAddressView extends StatefulWidget {
  const SavedAddressView({super.key});

  @override
  State<SavedAddressView> createState() => _SavedAddressViewState();
}

class _SavedAddressViewState extends State<SavedAddressView> {
  final controller = Get.put(EcomAddressController());
  final addAddressController = Get.put(AddAddressController());

  final ScrollController _scrollControllerOne = ScrollController();

  @override
  void initState() {
    super.initState();
    controller.clearAllVariables();
    controller.getSavedAddressFunction(context: context);
    _setupScrollController();
  }

  void _setupScrollController() {
    _scrollControllerOne.addListener(() {
      if (_scrollControllerOne.position.pixels == _scrollControllerOne.position.maxScrollExtent) {
        // Load more data when reaching the bottom
        if (!controller.isLoading && controller.hasMoreData) {
          controller.getSavedAddressFunction(context: context, isLoadMore: true);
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
          text: 'Saved Address',
          size: 18,
          color: AppColor.black,
          fontWeight: FontWeight.w400,
        ),
        actions: [
          GestureDetector(
            onTap: () {
              addAddressController.clearAllVariables();
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddAddressView()),
              );
            },
            child: Container(
                padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                margin: const EdgeInsets.only(right: 16),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6), border: Border.all(color: AppColor.black.withOpacity(.1))),
                child: text(
                  text: 'Add New Address',
                  size: 14,
                  color: AppColor.black,
                  fontWeight: FontWeight.w400,
                )),
          )
        ],
      ),
      body: GetBuilder(
          init: controller,
          id: 'isLoading',
          builder: (obj) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Skeletonizer(
                enabled: obj.isLoading,
                enableSwitchAnimation: obj.isLoading,
                child: obj.isLoading
                    ? SingleChildScrollView(
                        controller: _scrollControllerOne,
                        child: Column(
                          children: [
                            AddressListing(
                              index: -1,
                              isSetAddressId: true,
                              isFromCheckout: false,
                              shippingAddress: ShippingAddress(),
                              title: 'home',
                              address: 'address',
                            ),
                            const SizedBox(height: 14),
                            AddressListing(
                              index: -1,
                              isSetAddressId: true,
                              isFromCheckout: false,
                              shippingAddress: ShippingAddress(),
                              title: 'home',
                              address: 'address',
                            ),
                          ],
                        ),
                      )
                    : obj.shippingAddressList.isEmpty
                        ? const MaintenanceView(
                            image:
                                'https://res.cloudinary.com/dsvuvx1iq/image/upload/v1735033400/w2vpi9khafpttec0uwt8.gif',
                            subtitle: 'Add a new address to make checkout faster and more convenient.',
                            title: 'No Saved Addresses Yet',
                          )
                        : ListView.separated(
                            // padding: const EdgeInsets.all(16),
                            itemCount: obj.shippingAddressList.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              final item = obj.shippingAddressList[index];
                              return AddressListing(
                                index: index,
                                isSetAddressId: true,
                                isFromCheckout: false,
                                shippingAddress: item,
                                address: "${item.address},${item.city},${item.state},${item.pinCode}",
                                title: item.title ?? '',
                              );
                            },
                            separatorBuilder: (context, index) {
                              return const SizedBox(height: 14);
                            },
                          ),
              ),
            );
          }),
    );
  }
}
