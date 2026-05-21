import 'package:flutter/material.dart';
import '../models/booking_model.dart';
import 'package:live_green/models/hotel_model.dart';
import 'package:live_green/bookigs/eticket_screen.dart';
import 'package:live_green/detail_Screen/detail_screen.dart';
import 'package:live_green/data/hotel_data.dart';

class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key});

  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  Widget _buildStars(double rating) {
    List<Widget> stars = [];
    for (int i = 1; i <= 5; i++) {
      stars.add(
        Icon(
          Icons.star,
          size: 16,
          color: i <= rating ? Colors.amber : Colors.grey[300],
        ),
      );
    }
    return Row(children: stars);
  }

  void _showReviewDialog(Booking booking) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Write a Review", style: TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("How was your stay at ${booking.hotelName}?"),
            const SizedBox(height: 15),
            TextField(
              maxLines: 3,
              decoration: InputDecoration(
                hintText: "Share your experience...",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF5D5FEF)),
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Review submitted successfully!")));
            },
            child: const Text("Submit", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _confirmCancel(Booking booking) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Theme.of(context).cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text("Cancel Booking?", style: TextStyle(color: isDark ? Colors.white : Colors.black)),
        content: Text("Are you sure you want to cancel this booking?",
            style: TextStyle(color: isDark ? Colors.white70 : Colors.black54)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("No")),
          TextButton(
            onPressed: () {
              setState(() {
                booking.status = "Cancelled";
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Booking Moved to Past History")),
              );
              _tabController.animateTo(1);
            },
            child: const Text("Yes, Cancel", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = Theme.of(context).scaffoldBackgroundColor;
    final textColor = isDark ? Colors.white : Colors.black;

    final upcomingList = globalBookings.where((b) => b.status != "Cancelled").toList();
    final pastList = globalBookings.where((b) => b.status == "Cancelled").toList();

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        centerTitle: true,
        title: Text("My Bookings", style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
      ),
      body: Column(
        children: [
          TabBar(
            controller: _tabController,
            labelColor: const Color(0xFF5D5FEF),
            unselectedLabelColor: isDark ? Colors.white54 : Colors.grey,
            indicatorColor: const Color(0xFF5D5FEF),
            indicatorWeight: 3,
            tabs: const [Tab(text: "Upcoming"), Tab(text: "Past")],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildBookingList(upcomingList, true, isDark),
                _buildBookingList(pastList, false, isDark),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookingList(List<Booking> list, bool isUpcoming, bool isDark) {
    if (list.isEmpty) {
      return Center(
          child: Text(
              isUpcoming ? "No Upcoming Bookings" : "No Past Bookings",
              style: TextStyle(color: isDark ? Colors.white54 : Colors.grey)
          )
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: list.length,
      itemBuilder: (context, index) {
        return _bookingCard(list[index], isUpcoming, isDark);
      },
    );
  }

  Widget _bookingCard(Booking booking, bool isUpcoming, bool isDark) {
    final cardColor = Theme.of(context).cardColor;
    final textColor = isDark ? Colors.white : Colors.black;
    final subTextColor = isDark ? Colors.white60 : Colors.black54;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black45 : Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("ID: ${booking.bookingId ?? 'N/A'}",
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF5D5FEF))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: (booking.status == "Confirmed") ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(booking.status ?? "Confirmed",
                    style: TextStyle(
                        color: (booking.status == "Confirmed") ? Colors.green : Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 10
                    )),
              ),
            ],
          ),

          const SizedBox(height: 15),
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: booking.imagePath != null
                    ? Image.asset(booking.imagePath!, width: 85, height: 85, fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(width: 85, height: 85, color: Colors.grey))
                    : Container(width: 85, height: 85, color: isDark ? Colors.grey[800] : Colors.grey[300]),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        _buildStars(booking.rating),
                        const SizedBox(width: 5),
                        Text(
                            "${booking.rating} ",
                            style: TextStyle(fontSize: 11, color: subTextColor)
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(booking.hotelName ?? "Hotel Name",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: textColor)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.location_on, size: 14, color: subTextColor),
                        const SizedBox(width: 2),
                        Text(booking.location ?? "Location",
                            style: TextStyle(color: subTextColor, fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: isDark ? Colors.grey[700]! : Colors.grey[300]!),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: isUpcoming ? () => _confirmCancel(booking) : () => _showReviewDialog(booking),
                  child: Text(isUpcoming ? "Cancel" : "Write a Review", style: TextStyle(color: textColor)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5D5FEF),
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: () async {
                    if (isUpcoming) {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => ETicketScreen(booking: booking)));
                    } else {
                      List<HotelModel> allHotels = await loadHotels();
                      final originalHotel = allHotels.firstWhere(
                            (h) => h.hotelName == booking.hotelName,
                        orElse: () => allHotels.first,
                      );

                      if (context.mounted) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailScreen(
                              hotel: originalHotel,
                              onFavoriteToggle: () {
                                setState(() {});
                              },
                            ),
                          ),
                        );
                      }
                    }
                  },
                  child: Text(isUpcoming ? "View E-Ticket" : "Book Again",
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}