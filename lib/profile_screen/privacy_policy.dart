import 'package:flutter/material.dart';

class Privacy_Policy extends StatelessWidget {
  const Privacy_Policy({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final backgroundColor = theme.scaffoldBackgroundColor;
    final textColor = isDark ? Colors.white : Colors.black;
    final subTextColor = isDark ? Colors.white70 : Colors.grey.shade700;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Privacy Policy',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: backgroundColor,
        elevation: 0,
        foregroundColor: textColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Last Updated: January 2026",
              style: TextStyle(color: isDark ? Colors.white38 : Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 20),


            _buildSectionTitle('1. Types of Data We Collect', textColor),
            _buildSectionText(
                'We collect personal information that you provide to us, such as your name, email address, phone number, and payment details when you make a booking.',
                subTextColor
            ),

            const SizedBox(height: 25),


            _buildSectionTitle('2. Use of Your Personal Data', textColor),
            _buildSectionText(
                'Your data is used to process your hotel bookings, send confirmation emails, and provide customer support. We also use this information to personalize your experience.',
                subTextColor
            ),

            const SizedBox(height: 25),

            _buildSectionTitle('3. Disclosure of Your Personal Data', textColor),
            _buildSectionText(
                'We do not sell your data. However, we share necessary information with our hotel partners to complete your stay.',
                subTextColor
            ),

            const SizedBox(height: 25),

            _buildSectionTitle('4. Data Security', textColor),
            _buildSectionText(
                'We implement industry-standard security measures to protect your data. Your payment information is encrypted using Secure Socket Layer (SSL) technology.',
                subTextColor
            ),

            const SizedBox(height: 40),
            Center(
              child: Text(
                'Contact us: support@livegreen.com',
                style: TextStyle(
                    color: isDark ? const Color(0xFF5D5FEF) : Colors.blueAccent.shade700,
                    fontWeight: FontWeight.w500
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 20,
          color: color,
        ),
      ),
    );
  }

  Widget _buildSectionText(String text, Color color) {
    return Text(
      text,
      textAlign: TextAlign.justify,
      style: TextStyle(
        fontSize: 16,
        color: color,
        height: 1.5,
      ),
    );
  }
}