import 'package:flutter/material.dart';
import 'package:live_green/data/app_colors.dart';
import 'package:live_green/detail_Screen/review_screen.dart';
import '../models/hotel_model.dart';
import 'package:live_green/detail_Screen/full_Image_screen.dart';
import 'package:live_green/detail_Screen/photos_gridscreen.dart';
import 'package:live_green/detail_Screen/Confirm_Payscreen.dart';

class DetailScreen extends StatefulWidget {
  final HotelModel hotel;
  final VoidCallback onFavoriteToggle; // 👈 Status sync karne ke liye

  const DetailScreen({super.key, required this.hotel, required this.onFavoriteToggle});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  DateTime focusedDay = DateTime(2026, 5, 1);
  DateTime? rangeStart;
  DateTime? rangeEnd;
  int adults = 2;
  int children = 0;

  int get totalNights {
    if (rangeStart != null && rangeEnd != null) {
      int days = rangeEnd!.difference(rangeStart!).inDays;
      return days == 0 ? 1 : days;
    }
    return 1;
  }

  void _showCalendarSheet() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) {
          int daysInMonth = DateTime(focusedDay.year, focusedDay.month + 1, 0).day;
          int firstDayOffset = DateTime(focusedDay.year, focusedDay.month, 1).weekday % 7;
          List<String> months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];

          return Container(
            height: MediaQuery.of(context).size.height * 0.8,
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Text("Select Date", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black)),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("${months[focusedDay.month - 1]}, ${focusedDay.year}", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black)),
                    Row(children: [
                      _navBtn(Icons.arrow_back, () => setSheetState(() => focusedDay = DateTime(focusedDay.year, focusedDay.month - 1))),
                      const SizedBox(width: 10),
                      _navBtn(Icons.arrow_forward, () => setSheetState(() => focusedDay = DateTime(focusedDay.year, focusedDay.month + 1))),
                    ]),
                  ],
                ),
                const SizedBox(height: 20),
                _buildDaysHeader(isDark),
                Expanded(
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7),
                    itemCount: daysInMonth + firstDayOffset,
                    itemBuilder: (context, index) {
                      if (index < firstDayOffset) return const SizedBox();
                      int day = index - firstDayOffset + 1;
                      DateTime current = DateTime(focusedDay.year, focusedDay.month, day);
                      bool isSelected = (rangeStart != null && current == rangeStart) || (rangeEnd != null && current == rangeEnd);
                      bool isInRange = rangeStart != null && rangeEnd != null && current.isAfter(rangeStart!) && current.isBefore(rangeEnd!);

                      return GestureDetector(
                        onTap: () => setSheetState(() {
                          if (rangeStart == null || (rangeStart != null && rangeEnd != null)) {
                            rangeStart = current; rangeEnd = null;
                          } else {
                            rangeEnd = current.isBefore(rangeStart!) ? rangeStart : current;
                            if (current.isBefore(rangeStart!)) rangeStart = current;
                          }
                        }),
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isSelected ? const Color(0xFF5D5FEF) : (isInRange ? const Color(0xFF5D5FEF).withOpacity(0.2) : Colors.transparent),
                            shape: isSelected ? BoxShape.circle : BoxShape.rectangle,
                          ),
                          child: Text("$day", style: TextStyle(color: isSelected ? Colors.white : (isDark ? Colors.white : Colors.black))),
                        ),
                      );
                    },
                  ),
                ),
                _actionButton("Select Guest", () { if (rangeStart != null) { Navigator.pop(context); _showGuestSheet(); } }),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showGuestSheet() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Select Guest", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black)),
              _guestRow("Adults", adults, (v) => setSheetState(() => adults = v), isDark),
              _guestRow("Children", children, (v) => setSheetState(() => children = v), isDark),
              const SizedBox(height: 30),
              _actionButton("Next", () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (c) => ConfirmPayScreen(
                  hotel: widget.hotel, nights: totalNights, adults: adults, children: children, checkIn: rangeStart!, checkOut: rangeEnd ?? rangeStart!,
                )));
              }),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;
    final subTextColor = isDark ? Colors.white60 : Colors.black54;
    final dividerColor = isDark ? Colors.white12 : Colors.black12;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
                  child: Image.asset(widget.hotel.coverImage, height: 320, width: double.infinity, fit: BoxFit.cover),
                ),
                Positioned(top: 50, left: 20, child: _circleIcon(Icons.arrow_back, isDark, () => Navigator.pop(context))),

                Positioned(top: 50, right: 20, child: _circleIcon(
                    widget.hotel.isFavorite ? Icons.favorite : Icons.favorite_border,
                    isDark,
                        () {
                      setState(() => widget.hotel.isFavorite = !widget.hotel.isFavorite);
                      widget.onFavoriteToggle(); // 👈 Home Screen refresh hogi
                    },
                    color: widget.hotel.isFavorite ? Colors.red : null
                )),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    const Icon(Icons.star, color: Colors.amber, size: 22),
                    Text(" ${widget.hotel.rating} (${widget.hotel.reviews} Reviews)", style: TextStyle(color: subTextColor)),
                  ]),
                  const SizedBox(height: 8),
                  Text(widget.hotel.hotelName, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: textColor)),
                  Row(children: [Icon(Icons.location_on_outlined, size: 18, color: subTextColor), Text(widget.hotel.location, style: TextStyle(color: subTextColor))]),
                ],
              ),
            ),

            Divider(color: dividerColor),

            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text("Overview", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: textColor)),
                const SizedBox(height: 6),
                Text(widget.hotel.overview, style: TextStyle(fontSize: 15, height: 1.4, color: textColor.withOpacity(0.8))),
              ]),
            ),

            Divider(color: dividerColor),

            _sectionHeader("Photos", isDark, () => Navigator.push(context, MaterialPageRoute(builder: (_) => PhotosGridScreen(photos: widget.hotel.photos)))),
            _photoList(),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(children: [
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text("Room in boutique hotel", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: textColor)),
                  Text("hosted by Marine", style: TextStyle(color: subTextColor)),
                ])),
                CircleAvatar(radius: 28, backgroundImage: AssetImage(widget.hotel.coverImage)),
              ]),
            ),

            _amenitiesWrap(subTextColor),

            Divider(color: dividerColor),

            // --- FEATURES ---
            _infoRow(Icons.cleaning_services_outlined, "Enhanced Clean", "Host committed to 5-step enhanced cleaning process.", textColor, subTextColor),
            _infoRow(Icons.location_on_outlined, "Great Location", "95% of recent guests give the location a 5-star rating.", textColor, subTextColor),
            _infoRow(Icons.calendar_today_outlined, "Free cancellation", "Free cancellation until 2:00 PM on 8 May.", textColor, subTextColor),

            const SizedBox(height: 120),
          ],
        ),
      ),

      bottomSheet: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          border: Border(top: BorderSide(color: dividerColor)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            RichText(text: TextSpan(style: TextStyle(color: textColor), children: [
              TextSpan(text: "₹${widget.hotel.pricePerNight}", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              TextSpan(text: " / night", style: TextStyle(fontSize: 14, color: subTextColor)),
            ])),
            SizedBox(
              height: 50, width: 160,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF5D5FEF), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                onPressed: _showCalendarSheet,
                child: const Text("Select Date", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- REUSABLE WIDGETS ---
  Widget _circleIcon(IconData icon, bool isDark, VoidCallback onTap, {Color? color}) => GestureDetector(
    onTap: onTap,
    child: CircleAvatar(
      backgroundColor: isDark ? Colors.white12 : Colors.white.withOpacity(0.8),
      child: Icon(icon, color: color ?? (isDark ? Colors.white : Colors.black)),
    ),
  );

  Widget _sectionHeader(String title, bool isDark, VoidCallback onTap) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black)),
      TextButton(onPressed: onTap, child: Text("See all", style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold))),
    ]),
  );

  Widget _photoList() => SizedBox(
    height: 110,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: widget.hotel.photos.length,
      itemBuilder: (context, index) => GestureDetector(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FullImageScreen(photos: widget.hotel.photos, startIndex: index))),
        child: Container(
          margin: const EdgeInsets.only(left: 12),
          width: 140,
          child: ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.asset(widget.hotel.photos[index], fit: BoxFit.cover)),
        ),
      ),
    ),
  );

  Widget _amenitiesWrap(Color subTextColor) => Padding(
    padding: const EdgeInsets.all(12.0),
    child: Wrap(spacing: 10, children: [
      Text("${widget.hotel.guests} guests •", style: TextStyle(color: subTextColor)),
      Text("${widget.hotel.bedrooms} bedrooms •", style: TextStyle(color: subTextColor)),
      Text("${widget.hotel.beds} beds •", style: TextStyle(color: subTextColor)),
      Text("${widget.hotel.bathrooms} bathrooms", style: TextStyle(color: subTextColor)),
    ]),
  );

  Widget _infoRow(IconData icon, String title, String desc, Color textColor, Color subTextColor) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, size: 28, color: textColor),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: textColor)),
        Text(desc, style: TextStyle(color: subTextColor)),
      ])),
    ]),
  );

  Widget _navBtn(IconData icon, VoidCallback onTap) => GestureDetector(onTap: onTap, child: Container(padding: const EdgeInsets.all(5), decoration: BoxDecoration(color: const Color(0xFF5D5FEF), borderRadius: BorderRadius.circular(8)), child: Icon(icon, color: Colors.white, size: 20)));

  Widget _buildDaysHeader(bool isDark) => Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: ["Su","Mo","Tu","We","Th","Fr","Sa"].map((d) => Text(d, style: TextStyle(color: isDark ? Colors.white60 : Colors.grey, fontWeight: FontWeight.bold))).toList());

  Widget _guestRow(String title, int count, Function(int) onUpdate, bool isDark) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: isDark ? Colors.white : Colors.black)),
      Row(children: [
        IconButton(onPressed: () => count > 0 ? onUpdate(count - 1) : null, icon: Icon(Icons.remove_circle_outline, color: isDark ? Colors.white70 : Colors.black54)),
        Text("$count", style: TextStyle(fontSize: 18, color: isDark ? Colors.white : Colors.black)),
        IconButton(onPressed: () => onUpdate(count + 1), icon: const Icon(Icons.add_circle, color: Color(0xFF5D5FEF))),
      ]),
    ]),
  );

  Widget _actionButton(String text, VoidCallback onTap) => SizedBox(width: double.infinity, height: 55, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF5D5FEF), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))), onPressed: onTap, child: Text(text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))));
}