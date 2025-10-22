import 'package:flutter/material.dart';
import 'package:get/instance_manager.dart';

import '../../../../../../const/colors.dart';
import '../../../add_address/controller/add_address_controller.dart';
import '../../../add_address/view/add_address_view.dart';
import '../../../saved_address/controller/address_controller.dart';
import '../../../saved_address/model/ecom_address_model.dart';

class AddressListing extends StatelessWidget {
  final ShippingAddress shippingAddress;
  final String title;
  final int index;
  final String address;
  final bool isFromCheckout;
  final bool isSetAddressId;
  const AddressListing(
      {super.key,
      required this.title,
      required this.index,
      required this.address,
      required this.isSetAddressId,
      required this.isFromCheckout,
      required this.shippingAddress});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 14,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColor.black,
          width: .2,
        ),
        color: const Color(0xffF8F8F8),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Row(
            children: [
              isFromCheckout
                  ? Container(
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
                      child: isSetAddressId
                          ? const CircleAvatar(
                              backgroundColor: AppColor.primaryColor,
                            )
                          : null,
                    )
                  : Container(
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
                      child: const CircleAvatar(
                        backgroundColor: Colors.transparent,
                      ),
                    ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  title.toUpperCase(),
                  style: const TextStyle(
                    color: AppColor.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Row(
                children: [
                  IconButton(
                    padding: EdgeInsets.zero,
                    icon: Container(
                      height: 24,
                      width: 24,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColor.primaryColor,
                          width: 1,
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.edit,
                        size: 18,
                        color: AppColor.primaryColor,
                      ),
                    ),
                    onPressed: () {
                      final controller = Get.put(AddAddressController());
                      controller.setUpdate(shippingAddress);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const AddAddressView()),
                      );
                    },
                  ),
                  if (isFromCheckout == false)
                    IconButton(
                      padding: EdgeInsets.zero,
                      icon: Container(
                        height: 24,
                        width: 24,
                        decoration: BoxDecoration(
                          color: AppColor.lightPrimaryColor,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.delete,
                          size: 18,
                          color: AppColor.primaryColor,
                        ),
                      ),
                      onPressed: () {
                        final controller = Get.put(EcomAddressController());
                        controller.addressDeleteFunction(
                            context: context, addressId: shippingAddress.id ?? '', index: index);
                      },
                    ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Text(
                  address,
                  style: const TextStyle(
                    color: AppColor.black,
                    fontSize: 13,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
