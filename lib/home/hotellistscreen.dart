import 'package:flutter/material.dart';
import '../models/hotel_model.dart';
import 'package:live_green/data/hotel_service.dart';
import 'hotel_card.dart';

class HotelListScreen extends StatefulWidget {
  final String cityName;
  final String propertyType;

  const HotelListScreen({
    super.key,
    required this.cityName,
    required this.propertyType,
  });

  @override
  State<HotelListScreen> createState() => _HotelListScreenState();
}

class _HotelListScreenState extends State<HotelListScreen> {
  List<HotelModel> allHotels = [];
  List<HotelModel> displayedHotels = [];
  bool isLoading = true;

  // Filter States
  String selectedSort = "Near by location";
  List<String> selectedLocalities = [];
  double minPrice = 100;
  double maxPrice = 10000;
  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    final data = await HotelService.loadHotels();

    setState(() {
      allHotels = data.where((h) {
        if (widget.cityName.isNotEmpty) {
          return h.location.toLowerCase().trim() == widget.cityName.toLowerCase().trim();
        } else if (widget.propertyType.isNotEmpty) {
          return h.propertyType.toLowerCase().trim() == widget.propertyType.toLowerCase().trim();
        }
        return true;
      }).toList();

      displayedHotels = List.from(allHotels);
      isLoading = false;
    });
  }

  void _applyFilters() {
    setState(() {
      displayedHotels = allHotels.where((hotel) {
        bool matchesPrice = hotel.pricePerNight >= minPrice && hotel.pricePerNight <= maxPrice;
        bool matchesLocality = selectedLocalities.isEmpty || selectedLocalities.contains(hotel.hotelName);
        return matchesPrice && matchesLocality;
      }).toList();

      if (selectedSort == "Price - low to high") {
        displayedHotels.sort((a, b) => a.pricePerNight.compareTo(b.pricePerNight));
      } else if (selectedSort == "Price - high to low") {
        displayedHotels.sort((a, b) => b.pricePerNight.compareTo(a.pricePerNight));
      } else if (selectedSort == "Guest rating") {
        displayedHotels.sort((a, b) => b.rating.compareTo(a.rating));
      } else if (selectedSort == "Popularity") {
        displayedHotels.sort((a, b) => b.reviews.compareTo(a.reviews));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF0F0F1E) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black;

    String title = widget.cityName.isNotEmpty ? widget.cityName : widget.propertyType;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        centerTitle: true,
        title: Text(title, style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: textColor, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: Color(0xFF5D5FEF)))
          : Column(
        children: [
          // Filters Row
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: Row(
              children: [
                _buildFilterBtn("Sort", Icons.sort, () => _showSheet("Sort"), isDark),
                _buildFilterBtn("Locality", Icons.keyboard_arrow_down, () => _showSheet("Locality"), isDark),
                _buildFilterBtn("Price", Icons.keyboard_arrow_down, () => _showSheet("Price"), isDark),
              ],
            ),
          ),
          Expanded(
            child: displayedHotels.isEmpty
                ? Center(child: Text("No $title found", style: TextStyle(color: textColor, fontSize: 16)))
                : ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: displayedHotels.length,
              itemBuilder: (context, index) => HotelCard(hotel: displayedHotels[index]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterBtn(String title, IconData icon, VoidCallback onTap, bool isDark) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E2C) : Colors.white,
          border: Border.all(color: isDark ? Colors.white10 : Colors.grey.shade300),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(children: [
          Text(title, style: TextStyle(color: isDark ? Colors.white : Colors.black, fontSize: 13)),
          const SizedBox(width: 5),
          Icon(icon, size: 14, color: isDark ? Colors.white70 : Colors.black54)
        ]),
      ),
    );
  }

  void _showSheet(String type) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? const Color(0xFF1E1E2C) : Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(child: Container(width: 40, height: 4, margin: const EdgeInsets.only(bottom: 20), color: isDark ? Colors.white24 : Colors.grey[300])),
                  Text(type == "Sort" ? "Sort by" : type, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black)),
                  const SizedBox(height: 15),

                  if (type == "Sort") ...[
                    _sortOption("Popularity", Icons.poll_outlined, setSheetState, isDark),
                    _sortOption("Near by location", Icons.location_on_outlined, setSheetState, isDark),
                    _sortOption("Guest rating", Icons.star_border, setSheetState, isDark),
                    _sortOption("Price - low to high", Icons.monetization_on_outlined, setSheetState, isDark),
                    _sortOption("Price - high to low", Icons.monetization_on_outlined, setSheetState, isDark),
                  ],

                  if (type == "Locality") ...[
                    ...allHotels.take(8).map((h) => CheckboxListTile(
                      activeColor: const Color(0xFF5D5FEF),
                      contentPadding: EdgeInsets.zero,
                      value: selectedLocalities.contains(h.hotelName),
                      title: Text(h.hotelName, style: TextStyle(color: isDark ? Colors.white : Colors.black, fontSize: 14)),
                      onChanged: (v) => setSheetState(() => v! ? selectedLocalities.add(h.hotelName) : selectedLocalities.remove(h.hotelName)),
                    )),
                  ],

                  if (type == "Price") ...[
                    const SizedBox(height: 10),
                    RangeSlider(
                      activeColor: const Color(0xFF5D5FEF),
                      values: RangeValues(minPrice, maxPrice),
                      min: 100, max: 10000,
                      onChanged: (v) => setSheetState(() { minPrice = v.start; maxPrice = v.end; }),
                    ),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text("₹${minPrice.toInt()}", style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold)),
                      Text("₹${maxPrice.toInt()}", style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold))
                    ])
                  ],

                  const SizedBox(height: 30),
                  Row(
                    children: [
                      Expanded(child: TextButton(
                        onPressed: () {
                          setState(() { selectedSort = "Near by location"; selectedLocalities.clear(); minPrice = 100; maxPrice = 10000; _applyFilters(); });
                          Navigator.pop(context);
                        },
                        child: Text("Reset", style: TextStyle(color: isDark ? Colors.white60 : Colors.grey)),
                      )),
                      const SizedBox(width: 15),
                      Expanded(child: ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF5D5FEF), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                        onPressed: () { _applyFilters(); Navigator.pop(context); },
                        child: const Text("Apply Filters", style: TextStyle(color: Colors.white)),
                      )),
                    ],
                  )
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _sortOption(String title, IconData icon, StateSetter setSheetState, bool isDark) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: isDark ? Colors.white70 : Colors.black54, size: 20),
      title: Text(title, style: TextStyle(color: isDark ? Colors.white : Colors.black, fontSize: 14)),
      trailing: selectedSort == title ? const Icon(Icons.check_circle, color: Color(0xFF5D5FEF), size: 20) : null,
      onTap: () => setSheetState(() => selectedSort = title),
    );
  }
}