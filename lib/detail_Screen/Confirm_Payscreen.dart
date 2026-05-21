import 'package:flutter/material.dart';
import '../models/hotel_model.dart';
import '../models/booking_model.dart';
import 'package:live_green/bookigs/bookigs.dart';
import 'package:live_green/detail_Screen/booking_success_screen.dart';

class ConfirmPayScreen extends StatefulWidget {
  final HotelModel hotel;
  final int nights;
  final int adults;
  final int children;
  final DateTime checkIn;
  final DateTime checkOut;

  const ConfirmPayScreen({
    super.key,
    required this.hotel,
    required this.nights,
    required this.adults,
    required this.children,
    required this.checkIn,
    required this.checkOut,
  });

  @override
  State<ConfirmPayScreen> createState() => _ConfirmPayScreenState();
}

class _ConfirmPayScreenState extends State<ConfirmPayScreen> {
  late int currentAdults;
  late int currentChildren;
  late DateTime currentCheckIn;
  late DateTime currentCheckOut;
  late int currentNights;

  String paymentPlan = "full";
  String selectedPaymentMethod = "visa";

  double subtotal = 0;
  double total = 0;

  double couponDiscount = 0.0;
  final double occupancyTaxes = 10.0;

  @override
  void initState() {
    super.initState();
    currentAdults = widget.adults;
    currentChildren = widget.children;
    currentCheckIn = widget.checkIn;
    currentCheckOut = widget.checkOut;
    currentNights = widget.nights;
    _updatePricing();
  }

  void _updatePricing() {
    setState(() {
      double basePrice = widget.hotel.pricePerNight.toDouble();
      currentNights = currentCheckOut.difference(currentCheckIn).inDays;
      if (currentNights < 1) currentNights = 1;
      subtotal = basePrice * currentNights;

      couponDiscount = 0.0;
      if (activeCoupon == "WELCOME50") {
        couponDiscount = subtotal * 0.5; // 50% Off
      } else if (activeCoupon == "SUMMER30") {
        couponDiscount = subtotal * 0.3; // 30% Off
      } else if (activeCoupon == "WEEKEND1000") {
        couponDiscount = 1000.0; // Flat 1000 Off
      }

      total = (subtotal - couponDiscount) + occupancyTaxes;
    });
  }

  void _showEditDateSheet() async {
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      initialDateRange: DateTimeRange(start: currentCheckIn, end: currentCheckOut),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      builder: (context, child) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Theme(
          data: isDark
              ? ThemeData.dark().copyWith(colorScheme: const ColorScheme.dark(primary: Color(0xFF5D5FEF)))
              : ThemeData.light().copyWith(colorScheme: const ColorScheme.light(primary: Color(0xFF5D5FEF))),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        currentCheckIn = picked.start;
        currentCheckOut = picked.end;
        _updatePricing();
      });
    }
  }

  void _showEditGuestSheet() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).cardColor,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Edit Guests", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black)),
              const SizedBox(height: 20),
              _guestCounterRow("Adults", currentAdults, (v) => setSheetState(() => currentAdults = v), isDark),
              _guestCounterRow("Children", currentChildren, (v) => setSheetState(() => currentChildren = v), isDark),
              const SizedBox(height: 25),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5D5FEF),
                    minimumSize: const Size(double.infinity, 55),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
                ),
                onPressed: () {
                  Navigator.pop(context);
                  _updatePricing();
                },
                child: const Text("Update Guests", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _guestCounterRow(String title, int count, Function(int) onUpdate, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: TextStyle(fontSize: 18, color: isDark ? Colors.white : Colors.black)),
          Row(
            children: [
              IconButton(
                onPressed: () => count > 1 ? onUpdate(count - 1) : null,
                icon: Icon(Icons.remove_circle_outline, color: isDark ? Colors.grey : Colors.black54),
              ),
              Text("$count", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black)),
              IconButton(
                onPressed: () => onUpdate(count + 1),
                icon: const Icon(Icons.add_circle_outline, color: Color(0xFF5D5FEF)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showConfirmDialog() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Theme.of(context).cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Confirm Booking", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black)),
              const SizedBox(height: 15),
              Text("Are you sure you want to book this hotel for ₹${total.toStringAsFixed(2)}?",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: isDark ? Colors.white70 : Colors.black54)),
              const SizedBox(height: 30),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Cancel", style: TextStyle(color: Colors.grey, fontSize: 16)),
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF5D5FEF), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                      onPressed: () {
                        final newBooking = Booking(
                          hotelName: widget.hotel.hotelName,
                          location: widget.hotel.location,
                          imagePath: widget.hotel.coverImage,
                          dateRange: "${_formatDate(currentCheckIn)} - ${_formatDate(currentCheckOut)}",
                          bookingId: "BK${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}",
                          totalPrice: total,
                          rating: widget.hotel.rating,
                          paymentMethod: selectedPaymentMethod,
                        );
                        globalBookings.insert(0, newBooking);

                        // RESET COUPON
                        activeCoupon = null;

                        Navigator.pop(context);
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const BookingSuccessScreen()));
                      },
                      child: const Text("Confirm", style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = Theme.of(context).scaffoldBackgroundColor;
    final cardColor = Theme.of(context).cardColor;
    final textColor = isDark ? Colors.white : Colors.black87;
    final subTextColor = isDark ? Colors.white60 : Colors.black54;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: IconButton(icon: Icon(Icons.arrow_back_ios, color: textColor), onPressed: () => Navigator.pop(context)),
        title: Text("Confirm & Pay", style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _hotelSummaryCard(cardColor, textColor, subTextColor),
            const SizedBox(height: 25),

            if (activeCoupon != null)
              Container(
                margin: const EdgeInsets.only(bottom: 20),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.green.withOpacity(0.3))
                ),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle, color: Colors.green, size: 20),
                    const SizedBox(width: 10),
                    Text("Coupon '$activeCoupon' Applied!", style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),

            Text("Your Booking Details", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor)),
            _detailTile("Dates", "${_formatDate(currentCheckIn)} - ${_formatDate(currentCheckOut)}", textColor, subTextColor, _showEditDateSheet),
            _detailTile("Guests", "$currentAdults adults | $currentChildren children", textColor, subTextColor, _showEditGuestSheet),
            const SizedBox(height: 25),
            Text("Choose how to pay", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor)),
            _payOption("Pay in full", "Pay the total now and you're all set.", "full", textColor, subTextColor),
            _payOption("Pay part now, part later", "Pay part later at the hotel.", "partial", textColor, subTextColor),
            const SizedBox(height: 25),
            _paymentMethodSection(textColor, cardColor),
            const SizedBox(height: 25),
            _priceDetailsSection(cardColor, textColor),
            const SizedBox(height: 30),
            _finalPayButton(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _hotelSummaryCard(Color cardBg, Color txt, Color subTxt) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: cardBg, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]),
      child: Row(
        children: [
          ClipRRect(borderRadius: BorderRadius.circular(15), child: Image.asset(widget.hotel.coverImage, width: 90, height: 90, fit: BoxFit.cover)),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [const Icon(Icons.star, color: Colors.amber, size: 16), Text(" ${widget.hotel.rating}", style: TextStyle(fontSize: 12, color: subTxt))]),
                Text(widget.hotel.hotelName, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: txt)),
                Text(widget.hotel.location, style: TextStyle(color: subTxt, fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _priceDetailsSection(Color cardBg, Color txt) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: cardBg, borderRadius: BorderRadius.circular(20)),
      child: Column(
        children: [
          _priceRow("₹${widget.hotel.pricePerNight} x $currentNights nights", "₹${subtotal.toStringAsFixed(2)}", txt),

          // DYNAMIC DISCOUNT ROW
          if (couponDiscount > 0)
            _priceRow("Coupon Discount", "-₹${couponDiscount.toStringAsFixed(2)}", Colors.green, isDiscount: true),

          _priceRow("Occupancy taxes", "₹${occupancyTaxes.toStringAsFixed(2)}", txt),
          const Divider(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Total Amount", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: txt)),
              Text("₹${total.toStringAsFixed(2)}", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF5D5FEF))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _detailTile(String title, String value, Color txt, Color sub, VoidCallback onTap) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: txt)),
      subtitle: Text(value, style: TextStyle(color: sub)),
      trailing: IconButton(icon: const Icon(Icons.edit_outlined, color: Color(0xFF5D5FEF)), onPressed: onTap),
    );
  }

  Widget _payOption(String title, String sub, String val, Color txt, Color subTxt) {
    return RadioListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: txt)),
      subtitle: Text(sub, style: TextStyle(color: subTxt)),
      value: val,
      groupValue: paymentPlan,
      activeColor: const Color(0xFF5D5FEF),
      onChanged: (v) => setState(() => paymentPlan = v.toString()),
    );
  }

  Widget _priceRow(String label, String value, Color color, {bool isDiscount = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: color)),
          Text(value, style: TextStyle(fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }

  Widget _finalPayButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF5D5FEF), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
        onPressed: _showConfirmDialog,
        child: const Text("Pay Now", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _paymentMethodSection(Color txt, Color card) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Pay with", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: txt)),
        const SizedBox(height: 10),
        Row(
          children: [
            _cardIcon(Icons.credit_card, "visa", card),
            _cardIcon(Icons.account_balance_wallet, "paypal", card),
            _cardIcon(Icons.apple, "apple", card),
          ],
        )
      ],
    );
  }

  Widget _cardIcon(IconData icon, String id, Color card) {
    bool isSel = selectedPaymentMethod == id;
    return GestureDetector(
      onTap: () => setState(() => selectedPaymentMethod = id),
      child: Container(
        margin: const EdgeInsets.only(right: 15),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: card,
          border: Border.all(color: isSel ? const Color(0xFF5D5FEF) : Colors.transparent, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: isSel ? const Color(0xFF5D5FEF) : Colors.grey),
      ),
    );
  }

  String _formatDate(DateTime date) {
    const months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
    return "${months[date.month - 1]} ${date.day.toString().padLeft(2, '0')}, ${date.year}";
  }
}