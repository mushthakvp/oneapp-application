import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/responsive.dart';

class ReviewListingWidget extends StatelessWidget {
  final String image;
  final String name;
  final String date;
  final String rating;
  final String description;
  const ReviewListingWidget({
    super.key,
    required this.name,
    required this.image,
    required this.date,
    required this.rating,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.width * 4,
        vertical: Responsive.height * 2,
      ),
      decoration: BoxDecoration(
        color: AppColor.grey,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: Responsive.radius * 6,
                backgroundImage: const CachedNetworkImageProvider(
                  "https://img.freepik.com/free-photo/portrait-friendly-looking-happy-attractive-male-model-with-moustache-beard-wearing-trendy-transparent-glasses-smiling-broadly-while-listening-interesting-story-waiting-mom-give-meal_176420-22400.jpg",
                ),
              ),
              SizedBox(width: Responsive.width * 5),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          "John Doe",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            fontFamily: GoogleFonts.urbanist().fontFamily,
                            color: AppColor.black,
                          ),
                        ),
                        const Spacer(),
                        Icon(
                          Icons.star,
                          color: AppColor.yellow,
                        ),
                        Text(
                          "4.3",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            fontFamily: GoogleFonts.urbanist().fontFamily,
                            color: AppColor.black,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: Responsive.height * 1),
                    Text(
                      "10/10/2023",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        fontFamily: GoogleFonts.urbanist().fontFamily,
                        color: AppColor.black,
                      ),
                    ),
                    SizedBox(height: Responsive.height * 1),
                  ],
                ),
              ),
            ],
          ),
          Text(
            "Lorem ipsum dolor sit abet, advising edit. Sed edison, nils nec utricle laconia, nils nisl aliquet nisl, eget aliquam nisl nisl eget nisl. Sed euismod, nisl nec ultricies lacinia, nisl nisl aliquet nisl, eget aliquam nisl nisl eget nisl.",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              fontFamily: GoogleFonts.urbanist().fontFamily,
              color: AppColor.black,
            ),
          ),
        ],
      ),
    );
  }
}
