import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/responsive.dart';
import '../../controller/order_history_detail_controller.dart';

class AddressView extends StatelessWidget {
  const AddressView({
    super.key,
    this.isEdit,
    this.onEdit,
    required this.controller,
  });

  final bool? isEdit;
  final Function()? onEdit;
  final OrderHistoryDetailController? controller;

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: controller,
        id: 'isLoading',
        builder: (objs) {
          return Skeletonizer(
            enabled: objs.isLoading,
            enableSwitchAnimation: objs.isLoading,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                color: AppColor.grey,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        controller?.getOrderDetailsModel.shippingAddress?.shippingAddress?.title ?? "",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          fontFamily: GoogleFonts.urbanist().fontFamily,
                        ),
                      ),
                      const Spacer(),
                      Visibility(
                        visible: isEdit ?? false,
                        child: IconButton(
                          style: IconButton.styleFrom(
                            padding: EdgeInsets.zero,
                            side: const BorderSide(
                              color: AppColor.primaryColor,
                              width: .2,
                            ),
                          ),
                          onPressed: onEdit,
                          icon: const Icon(
                            Icons.edit,
                            size: 18,
                            color: AppColor.primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    controller?.getOrderDetailsModel.shippingAddress?.shippingAddress?.name ?? "",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      fontFamily: GoogleFonts.urbanist().fontFamily,
                    ),
                  ),
                  SizedBox(height: Responsive.height * 1),
                  Text(
                    "${controller?.getOrderDetailsModel.shippingAddress?.shippingAddress?.address ?? ""}, ${controller?.getOrderDetailsModel.shippingAddress?.shippingAddress?.city ?? ""}, ${controller?.getOrderDetailsModel.shippingAddress?.shippingAddress?.state ?? ""}, ${controller?.getOrderDetailsModel.shippingAddress?.shippingAddress?.pinCode ?? ""}, ${controller?.getOrderDetailsModel.shippingAddress?.shippingAddress?.phone ?? ""}",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w100,
                      fontFamily: GoogleFonts.urbanist().fontFamily,
                      color: AppColor.black.withOpacity(.5),
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }
}
