import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/responsive.dart';

class FilterTittle extends StatelessWidget {
  const FilterTittle({
    super.key,
    required this.title,
    required this.onTap,
    required this.index,
    required this.selectedIndex,
    this.isSelected = false,
    required this.selectedCount,
  });

  final String title;
  final Function(int) onTap;
  final int index, selectedIndex, selectedCount;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTap(index);
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.only(
          top: Responsive.height * 2,
          bottom: Responsive.height * 2,
          left: Responsive.width * 4,
        ),
        decoration: BoxDecoration(
          gradient: index == selectedIndex
              ? LinearGradient(
                  colors: [Color(0xffFFFFFF).withOpacity(0), Color(0xff1c1c84).withOpacity(0.2)],
                  stops: [0, 1],
                  begin: Alignment.centerRight,
                  end: Alignment.centerLeft,
                )
              : null,
        ),
        child: Row(
          children: [
            Text(
              title,
              style: TextStyle(
                fontFamily: GoogleFonts.urbanist().fontFamily,
                fontSize: 14,
                color: index == selectedIndex ? AppColor.white : AppColor.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),
            Visibility(
              visible: isSelected,
              child: CircleAvatar(
                radius: 10,
                backgroundColor: AppColor.primaryColor,
                child: Center(
                  child: Text(
                    "$selectedCount",
                    style: const TextStyle(
                      color: AppColor.white,
                      fontSize: 10,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: Responsive.width * 1),
          ],
        ),
      ),
    );
  }
}
