import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ReturnPolicyTab extends StatelessWidget {
  const ReturnPolicyTab({super.key, required this.policy});

  final String policy;

  @override
  Widget build(BuildContext context) {
    return Text(
      policy,
      textAlign: TextAlign.left,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        fontFamily: GoogleFonts.urbanist().fontFamily,
      ),
    );
  }
}
