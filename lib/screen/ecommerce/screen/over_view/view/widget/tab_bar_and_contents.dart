import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/responsive.dart';
import '../../controller/over_view_controller.dart';
import 'return_policy_tab.dart';
import 'specification_tab.dart';

class TabBarAndContents extends StatelessWidget {
  const TabBarAndContents({
    super.key,
    required this.controller,
  });

  final EcomOverViewController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TabBar(
          indicator: RoundedTabIndicator(
            color: AppColor.primaryColor,
            radius: 20,
            height: 5,
          ),
          labelColor: AppColor.primaryColor,
          unselectedLabelColor: AppColor.black,
          dividerColor: AppColor.black.withOpacity(0.1),
          indicatorSize: TabBarIndicatorSize.tab,
          onTap: controller.changeTabIndex,
          tabs: const [
            Tab(
              text: "Specification",
            ),
            Tab(
              text: "Return Policy",
            ),
          ],
        ),
        SizedBox(height: Responsive.height * 2),
        GetBuilder(
          init: controller,
          id: "tabIndex",
          builder: (obj) {
            switch (obj.tabIndex) {
              case 0:
                return SpecificationTab(
                  controller: controller,
                );
              default:
                return ReturnPolicyTab(policy: controller.getProductDetailModel.data?.returnPolicy ?? '');
            }
          },
        ),
      ],
    );
  }
}

class RoundedTabIndicator extends Decoration {
  final Color color;
  final double radius;
  final double height;

  const RoundedTabIndicator({
    required this.color,
    required this.radius,
    required this.height,
  });

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _RoundedTabIndicatorPainter(color: color, radius: radius, height: height);
  }
}

class _RoundedTabIndicatorPainter extends BoxPainter {
  final Color color;
  final double radius;
  final double height;

  _RoundedTabIndicatorPainter({
    required this.color,
    required this.radius,
    required this.height,
  });

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    final Rect rect = Offset(
          offset.dx,
          configuration.size!.height - height,
        ) &
        Size(configuration.size!.width, height);

    final RRect rRect = RRect.fromRectAndCorners(
      rect,
      topLeft: Radius.circular(radius),
      topRight: Radius.circular(radius),
    );

    final Paint paint = Paint()..color = color;
    canvas.drawRRect(rRect, paint);
  }
}
