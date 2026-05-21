import 'package:flutter/material.dart';

class Terms_Conditions extends StatelessWidget {
  const Terms_Conditions({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final theme = Theme.of(context);

    final textColor = isDark ? Colors.white : Colors.black87;
    final subTextColor = isDark ? Colors.white60 : Colors.black54;
    final scaffoldBg = theme.scaffoldBackgroundColor;
    final cardBgColor = theme.cardColor;

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        title: Text('Help Center',
            style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: scaffoldBg, // Background se merge ho jayega
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: textColor, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text("How can we help you?",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: textColor)),
            const SizedBox(height: 10),
            Text("Check out our FAQs or contact our support team directly.",
                style: TextStyle(fontSize: 14, color: subTextColor)),

            const SizedBox(height: 30),


            Row(
              children: [
                _contactCard(Icons.chat_bubble_outline_rounded, "Live Chat", const Color(0xFF5D5FEF), cardBgColor, isDark),
                const SizedBox(width: 15),
                _contactCard(Icons.mail_outline_rounded, "Email Us", Colors.orangeAccent, cardBgColor, isDark),
              ],
            ),

            const SizedBox(height: 35),

            Text("Frequently Asked Questions",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor)),
            const SizedBox(height: 15),


            _faqTile("How do I cancel my booking?",
                "You can cancel your booking from the 'My Bookings' section in your profile.", isDark, cardBgColor),
            _faqTile("Is my payment secure?",
                "Yes, we use industry-standard encryption to protect your payment details.", isDark, cardBgColor),
            _faqTile("How to apply a coupon code?",
                "You can copy a code from the 'Offers' screen and it will automatically apply at checkout.", isDark, cardBgColor),

            const SizedBox(height: 40),


            Center(
              child: Column(
                children: [
                  TextButton(
                    onPressed: () {},
                    child: const Text("Read Full Terms & Conditions",
                        style: TextStyle(color: Color(0xFF5D5FEF), fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 10),
                  Text("App Version 1.0.0", style: TextStyle(color: subTextColor, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _contactCard(IconData icon, String label, Color color, Color bgColor, bool isDark) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 25),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(25),
          border: isDark ? Border.all(color: Colors.white.withOpacity(0.05)) : null,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.2 : 0.05),
              blurRadius: 15,
              offset: const Offset(0, 8),
            )
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 12),
            Text(label, style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black87)),
          ],
        ),
      ),
    );
  }

  Widget _faqTile(String question, String answer, bool isDark, Color bgColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        border: isDark ? Border.all(color: Colors.white.withOpacity(0.05)) : null,
      ),
      child: Theme(
        data: ThemeData().copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          iconColor: const Color(0xFF5D5FEF),
          collapsedIconColor: Colors.grey,
          childrenPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          title: Text(question,
              style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : Colors.black87
              )),
          children: [
            Text(answer,
                style: TextStyle(color: isDark ? Colors.white70 : Colors.black54, height: 1.5)),
          ],
        ),
      ),
    );
  }
}