import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SpecificationItems extends StatelessWidget {
  const SpecificationItems({
    super.key,
    required this.title,
    required this.data,
    required this.index,
  });

  final String title, data;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Column(
        crossAxisAlignment: index % 2 == 0 ? CrossAxisAlignment.start : CrossAxisAlignment.end,
        children: [
          Text(
            title,
            maxLines: 1,
            style: TextStyle(
              fontSize: 14,
              overflow: TextOverflow.ellipsis,
              fontWeight: FontWeight.w400,
              fontFamily: GoogleFonts.urbanist().fontFamily,
            ),
          ),
          Text(
            data,
            maxLines: 1,
            style: TextStyle(
              fontSize: 16,
              overflow: TextOverflow.ellipsis,
              fontWeight: FontWeight.bold,
              fontFamily: GoogleFonts.urbanist().fontFamily,
            ),
          ),
        ],
      ),
    );
  }
}
