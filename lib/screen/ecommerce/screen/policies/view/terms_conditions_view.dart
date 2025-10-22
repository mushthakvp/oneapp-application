import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../const/colors.dart';

class TermsConditionsView extends StatelessWidget {
  const TermsConditionsView({super.key});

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
          'Terms & Conditions',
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
                  'Terms and Conditions',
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
                  '1. ACCEPTANCE OF TERMS',
                  'By using OneApp, you agree to be bound by these Terms and Conditions. If you do not agree to these terms, please do not use our application.',
                ),
                _buildSection(
                  '2. USE OF THE APPLICATION',
                  '• You may use OneApp for lawful purposes only\n• You are responsible for maintaining the confidentiality of your account\n• You agree not to use the app for any illegal or unauthorized purpose\n• You must be at least 18 years old to use this application',
                ),
                _buildSection(
                  '3. USER ACCOUNT',
                  '• You must provide accurate and complete information when creating an account\n• You are responsible for all activities under your account\n• You must notify us immediately of any unauthorized use\n• We reserve the right to suspend or terminate accounts that violate these terms',
                ),
                _buildSection(
                  '4. PRIVACY',
                  'Your privacy is important to us. Please review our Privacy Policy for information on how we collect, use, and protect your personal data.',
                ),
                _buildSection(
                  '5. LIMITATION OF LIABILITY',
                  'OneApp shall not be liable for any indirect, incidental, special, or consequential damages arising from your use of the application.',
                ),
                _buildSection(
                  '6. MODIFICATIONS',
                  'We reserve the right to modify these terms at any time. Continued use of the application constitutes acceptance of modified terms.',
                ),
                _buildSection(
                  '7. CONTACT INFORMATION',
                  'For questions about these Terms and Conditions, please contact us at:\n\nEmail: care.one@oneapp.in\nPhone: 9078654321',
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
                        Icons.info_outline,
                        color: AppColor.primaryColor,
                        size: 24,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'By continuing to use OneApp, you acknowledge that you have read and understood these Terms and Conditions.',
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

