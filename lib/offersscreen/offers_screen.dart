import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// --- IMPORT ZARURI HAI ---
import '../models/booking_model.dart';

class OffersScreen extends StatelessWidget {
  const OffersScreen({super.key});

  // --- LOGIC: Copy to Clipboard & Update Global State ---
  void _copyCode(BuildContext context, String code) {
    Clipboard.setData(ClipboardData(text: code)).then((_) {
      // --- YEH LINE DISCOUNT APPLY KAREGI ---
      activeCoupon = code;

      if (context.mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Coupon '$code' Applied Successfully!"),
            behavior: SnackBarBehavior.floating,
            backgroundColor: const Color(0xFF5D5FEF),
            duration: const Duration(seconds: 2),
            margin: const EdgeInsets.all(15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black87;
    final subTextColor = isDark ? Colors.white60 : Colors.black54;
    final scaffoldBg = theme.scaffoldBackgroundColor;

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        title: Text("Special Offers",
            style: TextStyle(fontWeight: FontWeight.bold, color: textColor)),
        centerTitle: true,
        backgroundColor: scaffoldBg, // Theme background se merge hoga
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        physics: const BouncingScrollPhysics(),
        children: [
          _buildFeaturedOffer(isDark),
          const SizedBox(height: 30),
          Text("Available Coupons",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor)),
          const SizedBox(height: 15),

          _couponCard(
            context,
            title: "First Booking Offer",
            subtitle: "Get 50% OFF on your first booking.",
            code: "WELCOME50",
            color: Colors.orangeAccent,
            isDark: isDark,
          ),
          _couponCard(
            context,
            title: "Weekend Gateway",
            subtitle: "Flat ₹1000 OFF on weekend stays.",
            code: "WEEKEND1000",
            color: Colors.lightBlueAccent,
            isDark: isDark,
          ),
          _couponCard(
            context,
            title: "Summer Special",
            subtitle: "Up to 30% OFF on resort bookings.",
            code: "SUMMER30",
            color: Colors.greenAccent,
            isDark: isDark,
          ),

          const SizedBox(height: 20),
          Center(
            child: Text(
              "Terms & Conditions apply to all offers.",
              style: TextStyle(color: subTextColor, fontSize: 11),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildFeaturedOffer(bool isDark) {
    return Container(
      height: 170,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        gradient: LinearGradient(
          colors: isDark
              ? [const Color(0xFF5D5FEF), const Color(0xFF3F409C)] // Darker gradient for dark mode
              : [const Color(0xFF5D5FEF), const Color(0xFF8C8DFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF5D5FEF).withOpacity(isDark ? 0.2 : 0.4),
            blurRadius: 20,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20, bottom: -20,
            child: Icon(Icons.stars_rounded, size: 160, color: Colors.white.withOpacity(0.1)),
          ),
          Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text("LIMITED TIME OFFER",
                      style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
                ),
                const SizedBox(height: 15),
                const Text("40% OFF on\nLuxury Hotels",
                    style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold, height: 1.1)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _couponCard(BuildContext context, {
    required String title,
    required String subtitle,
    required String code,
    required Color color,
    required bool isDark,
  }) {
    final cardColor = Theme.of(context).cardColor;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardColor, // Dynamic card color from theme
        borderRadius: BorderRadius.circular(22),
        border: isDark ? Border.all(color: Colors.white.withOpacity(0.05)) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.05),
            blurRadius: 12,
            offset: const Offset(0, 6),
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 55, width: 55,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(Icons.confirmation_num_rounded, color: color, size: 28),
          ),
          const SizedBox(width: 15),
          // Text Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: isDark ? Colors.white : Colors.black87
                    )),
                const SizedBox(height: 4),
                Text(subtitle,
                    style: TextStyle(
                        color: isDark ? Colors.white60 : Colors.grey[600],
                        fontSize: 13
                    )),
                const SizedBox(height: 8),
                // Code Tag
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[100],
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(code,
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: color,
                          letterSpacing: 1.1,
                          fontSize: 12
                      )),
                ),
              ],
            ),
          ),
          // Copy Button
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => _copyCode(context, code),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFF5D5FEF).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text("COPY",
                    style: TextStyle(
                        color: Color(0xFF5D5FEF),
                        fontWeight: FontWeight.bold,
                        fontSize: 12
                    )),
              ),
            ),
          ),
        ],
      ),
    );
  }
}