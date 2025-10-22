import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../const/colors.dart';

class PrivacyPolicyView extends StatelessWidget {
  const PrivacyPolicyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.scaffoldColor,
      appBar: AppBar(
        backgroundColor: AppColor.primaryColor,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(
            Icons.arrow_back,
            color: AppColor.white,
          ),
        ),
        title: Text(
          'Privacy Policy',
          style: TextStyle(
            fontFamily: GoogleFonts.urbanist().fontFamily,
            color: AppColor.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Container(
          decoration: BoxDecoration(
            color: AppColor.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColor.primaryColor.withOpacity(0.1),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Privacy Policy',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColor.primaryColor,
                    fontFamily: GoogleFonts.urbanist().fontFamily,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Last updated: ${DateTime.now().year}',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColor.textGrey,
                    fontFamily: GoogleFonts.urbanist().fontFamily,
                  ),
                ),
                SizedBox(height: 24),
                _buildSection(
                  '1. INFORMATION WE COLLECT',
                  'We collect information you provide directly to us, such as when you create an account, make a purchase, or contact us for support. This may include:\n\n• Name and contact information\n• Email address and phone number\n• Payment information (processed securely)\n• Profile information and preferences\n• Communication records',
                ),
                _buildSection(
                  '2. HOW WE USE YOUR INFORMATION',
                  'We use your information to:\n\n• Provide, maintain, and improve our services\n• Process transactions and send related information\n• Send technical notices and support messages\n• Respond to your comments and questions\n• Personalize your experience\n• Send promotional communications (with your consent)',
                ),
                _buildSection(
                  '3. INFORMATION SHARING',
                  'We do not sell, trade, or otherwise transfer your personal information to third parties without your consent, except as described in this policy. We may share information with:\n\n• Service providers who assist us in operating our app\n• Legal authorities when required by law\n• Business partners with your explicit consent',
                ),
                _buildSection(
                  '4. DATA SECURITY',
                  'We implement appropriate security measures to protect your personal information against unauthorized access, alteration, disclosure, or destruction. This includes:\n\n• Encryption of sensitive data\n• Secure servers and databases\n• Regular security audits\n• Access controls and authentication',
                ),
                _buildSection(
                  '5. YOUR RIGHTS',
                  'You have the right to:\n\n• Access your personal information\n• Correct inaccurate information\n• Delete your personal information\n• Withdraw consent for data processing\n• Data portability\n• Object to processing',
                ),
                _buildSection(
                  '6. COOKIES AND TRACKING',
                  'We use cookies and similar technologies to enhance your experience and analyze usage patterns. You can control cookie settings through your device preferences.',
                ),
                _buildSection(
                  '7. CHILDREN\'S PRIVACY',
                  'Our services are not intended for children under 13. We do not knowingly collect personal information from children under 13. If we become aware of such collection, we will take steps to delete the information.',
                ),
                _buildSection(
                  '8. CHANGES TO THIS POLICY',
                  'We may update this Privacy Policy from time to time. We will notify you of any changes by posting the new policy on this page and updating the "Last updated" date.',
                ),
                _buildSection(
                  '9. CONTACT US',
                  'If you have any questions about this Privacy Policy, please contact us at:\n\nEmail: care.one@oneapp.in\nPhone: 9078654321\n\nOneApp\nBased in Bangalore, India',
                ),
                SizedBox(height: 20),
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColor.lightPrimaryColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.security,
                        color: AppColor.primaryColor,
                        size: 24,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Your privacy and data security are our top priorities. We are committed to protecting your personal information.',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColor.primaryColor,
                            fontFamily: GoogleFonts.urbanist().fontFamily,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Padding(
      padding: EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColor.black,
              fontFamily: GoogleFonts.urbanist().fontFamily,
            ),
          ),
          SizedBox(height: 8),
          Text(
            content,
            style: TextStyle(
              fontSize: 14,
              color: AppColor.black,
              height: 1.5,
              fontFamily: GoogleFonts.urbanist().fontFamily,
            ),
          ),
        ],
      ),
    );
  }
}

