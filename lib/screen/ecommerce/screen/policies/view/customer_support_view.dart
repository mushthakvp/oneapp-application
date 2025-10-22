import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../const/colors.dart';

class CustomerSupportView extends StatelessWidget {
  const CustomerSupportView({super.key});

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
          'Customer Support',
          style: TextStyle(
            fontFamily: GoogleFonts.urbanist().fontFamily,
            color: AppColor.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Support Header
            Container(
              width: double.infinity,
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
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: AppColor.lightPrimaryColor,
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Icon(
                        Icons.support_agent,
                        size: 40,
                        color: AppColor.primaryColor,
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'We\'re Here to Help!',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColor.black,
                        fontFamily: GoogleFonts.urbanist().fontFamily,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Get in touch with our support team for any assistance you need.',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColor.textGrey,
                        fontFamily: GoogleFonts.urbanist().fontFamily,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            
            // Contact Methods
            _buildContactCard(
              icon: Icons.phone,
              title: 'Phone Support',
              subtitle: 'Call us for immediate assistance',
              contact: '9078654321',
              onTap: () {
                // Handle phone call
                _showContactDialog(context, 'Phone', '9078654321');
              },
            ),
            SizedBox(height: 12),
            
            _buildContactCard(
              icon: Icons.email,
              title: 'Email Support',
              subtitle: 'Send us an email',
              contact: 'care.one@oneapp.in',
              onTap: () {
                // Handle email
                _showContactDialog(context, 'Email', 'care.one@oneapp.in');
              },
            ),
            SizedBox(height: 16),
            
            // Support Hours
            Container(
              width: double.infinity,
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
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          color: AppColor.primaryColor,
                          size: 24,
                        ),
                        SizedBox(width: 12),
                        Text(
                          'Support Hours',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColor.black,
                            fontFamily: GoogleFonts.urbanist().fontFamily,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    _buildTimeSlot('Monday - Friday', '9:00 AM - 6:00 PM'),
                    _buildTimeSlot('Saturday', '10:00 AM - 4:00 PM'),
                    _buildTimeSlot('Sunday', 'Closed'),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            
            // FAQ Section
            Container(
              width: double.infinity,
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
                    Row(
                      children: [
                        Icon(
                          Icons.help_outline,
                          color: AppColor.primaryColor,
                          size: 24,
                        ),
                        SizedBox(width: 12),
                        Text(
                          'Frequently Asked Questions',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColor.black,
                            fontFamily: GoogleFonts.urbanist().fontFamily,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    _buildFAQItem(
                      'How do I track my order?',
                      'You can track your order in the "My Orders" section of your profile.',
                    ),
                    _buildFAQItem(
                      'How can I change my address?',
                      'Go to "Saved Address" in your profile to manage your addresses.',
                    ),
                    _buildFAQItem(
                      'What payment methods do you accept?',
                      'We accept all major credit cards, debit cards, and digital wallets.',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String contact,
    required VoidCallback onTap,
  }) {
    return Container(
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: AppColor.lightPrimaryColor,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Icon(
                    icon,
                    color: AppColor.primaryColor,
                    size: 30,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColor.black,
                          fontFamily: GoogleFonts.urbanist().fontFamily,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColor.textGrey,
                          fontFamily: GoogleFonts.urbanist().fontFamily,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        contact,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColor.primaryColor,
                          fontFamily: GoogleFonts.urbanist().fontFamily,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 20,
                  color: AppColor.primaryColor,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTimeSlot(String day, String time) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            day,
            style: TextStyle(
              fontSize: 14,
              color: AppColor.black,
              fontFamily: GoogleFonts.urbanist().fontFamily,
            ),
          ),
          Text(
            time,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColor.primaryColor,
              fontFamily: GoogleFonts.urbanist().fontFamily,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFAQItem(String question, String answer) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            question,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColor.black,
              fontFamily: GoogleFonts.urbanist().fontFamily,
            ),
          ),
          SizedBox(height: 4),
          Text(
            answer,
            style: TextStyle(
              fontSize: 12,
              color: AppColor.textGrey,
              fontFamily: GoogleFonts.urbanist().fontFamily,
            ),
          ),
        ],
      ),
    );
  }

  void _showContactDialog(BuildContext context, String type, String contact) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Contact $type',
            style: TextStyle(
              fontFamily: GoogleFonts.urbanist().fontFamily,
              fontWeight: FontWeight.bold,
              color: AppColor.primaryColor,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                type == 'Phone' ? Icons.phone : Icons.email,
                size: 48,
                color: AppColor.primaryColor,
              ),
              SizedBox(height: 16),
              Text(
                contact,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColor.black,
                  fontFamily: GoogleFonts.urbanist().fontFamily,
                ),
              ),
              SizedBox(height: 8),
              Text(
                type == 'Phone' 
                    ? 'Tap to call this number'
                    : 'Tap to send an email',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColor.textGrey,
                  fontFamily: GoogleFonts.urbanist().fontFamily,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Close',
                style: TextStyle(
                  color: AppColor.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Handle contact action
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                type == 'Phone' ? 'Call' : 'Email',
                style: TextStyle(
                  color: AppColor.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

