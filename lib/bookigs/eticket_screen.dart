import 'package:flutter/material.dart';
import '../models/booking_model.dart';

class ETicketScreen extends StatelessWidget {
  final Booking booking;

  const ETicketScreen({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = Theme.of(context).scaffoldBackgroundColor;
    final cardColor = Theme.of(context).cardColor;
    final textColor = isDark ? Colors.white : Colors.black;
    final subTextColor = isDark ? Colors.white60 : Colors.black54;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.close, color: textColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("E-Ticket", style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: isDark ? Colors.black45 : Colors.black.withOpacity(0.08),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  )
                ],
              ),
              child: Column(
                children: [

                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
                    child: Image.asset(
                      booking.imagePath ?? 'assets/images/placeholder.png',
                      height: 180, width: double.infinity, fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(booking.hotelName ?? "Hotel", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: textColor)),
                        const SizedBox(height: 5),
                        Text(booking.location ?? "Location", style: TextStyle(color: subTextColor)),

                        const SizedBox(height: 20),
                        _customDashedLine(isDark),
                        const SizedBox(height: 20),


                        _buildDetailRow("Booking ID", booking.bookingId ?? "N/A", textColor, subTextColor),
                        const SizedBox(height: 20),

                        Text("Check-in / Check-out Date", style: TextStyle(color: subTextColor, fontSize: 12)),
                        const SizedBox(height: 4),
                        Text(booking.dateRange ?? "N/A", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: textColor)),

                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _infoItem("Total Paid", "₹${booking.totalPrice}", textColor, subTextColor),
                            _infoItem("Payment", (booking.paymentMethod ?? "VISA").toUpperCase(), textColor, subTextColor, isRight: true),
                          ],
                        ),

                        const SizedBox(height: 20),
                        _customDashedLine(isDark),
                        const SizedBox(height: 25),

                        Center(
                          child: Column(
                            children: [
                              Icon(Icons.qr_code_2, size: 110, color: isDark ? Colors.white : Colors.black87),
                              const SizedBox(height: 8),
                              Text("Scan at the reception", style: TextStyle(color: subTextColor, fontSize: 12, letterSpacing: 1)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5D5FEF),
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              onPressed: () {},
              child: const Text("Download E-Ticket", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              style: TextButton.styleFrom(
                minimumSize: const Size(double.infinity, 40),
              ),
              child: Text(
                  "Back to Bookings",
                  style: TextStyle(
                      color: subTextColor,
                      fontWeight: FontWeight.w500,
                      fontSize: 14
                  )
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, Color txt, Color sub) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: sub, fontSize: 13)),
        Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: txt)),
      ],
    );
  }

  Widget _infoItem(String label, String value, Color txt, Color sub, {bool isRight = false}) {
    return Column(
      crossAxisAlignment: isRight ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: sub, fontSize: 12)),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: txt)),
      ],
    );
  }

  Widget _customDashedLine(bool isDark) {
    return Row(
      children: List.generate(30, (index) => Expanded(
        child: Container(
          color: index % 2 == 0 ? Colors.transparent : (isDark ? Colors.grey[800] : Colors.grey[300]),
          height: 1,
        ),
      )),
    );
  }
}