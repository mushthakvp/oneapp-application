import 'package:flutter/material.dart';

import '../../controller/over_view_controller.dart';
import 'specification_items.dart';

class SpecificationTab extends StatelessWidget {
  final EcomOverViewController controller;
  const SpecificationTab({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: const EdgeInsets.all(10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // Two items per row
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 2.5, // Adjust for height and width ratio
      ),
      itemCount: controller.getProductDetailModel.data?.specification?.length ?? 0,
      itemBuilder: (context, index) {
        final spec = controller.getProductDetailModel.data?.specification?[index];
        return SpecificationItems(
          title: spec?.title ?? '',
          data: spec?.solution ?? '',
          index: index,
        );
      },
    );
  }
}
