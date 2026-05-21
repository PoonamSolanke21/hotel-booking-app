import 'package:flutter/material.dart';
import 'package:live_green/detail_Screen/detail_screen.dart';
import 'package:live_green/profile_screen/profilescreen.dart';
import '../models/hotel_model.dart';
import 'package:live_green/data/hotel_service.dart';
import 'hotel_card.dart';
import 'package:live_green/home/hotellistscreen.dart';
import 'package:live_green/home/wishlist_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCity = "Mumbai";
  List<HotelModel> allHotels = [];
  List<HotelModel> searchResults = [];
  TextEditingController searchController = TextEditingController();

  final List<Map<String, String>> cityList = [
    {"name": "Mumbai", "image": "assets/images/city/mumbai.png"},
    {"name": "Goa", "image": "assets/images/city/goa.png"},
    {"name": "Jaipur", "image": "assets/images/city/jaipur.png"},
    {"name": "Surat", "image": "assets/images/city/surat1.png"},
    {"name": "Manali", "image": "assets/images/city/manali.png"},
    {"name": "Delhi", "image": "assets/images/city/delhi.png"},
    {"name": "Bangalore", "image": "assets/images/city/bangalore.png"},
    {"name": "Kerala", "image": "assets/images/city/kerala.png"},
    {"name": "Hyderabad", "image": "assets/images/city/hyderabad.png"},
  ];

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    final hotels = await HotelService.loadHotels();
    setState(() {
      allHotels = hotels;
    });
  }

  void _syncFavoriteStatus() {
    setState(() {});
  }

  void _filterHotels(String query) {
    if (query.isEmpty) {
      setState(() => searchResults = []);
      return;
    }
    setState(() {
      searchResults = allHotels
          .where((h) => h.hotelName.toLowerCase().startsWith(query.toLowerCase()))
          .toList();
    });
  }

  List<HotelModel> getBestHotels() {
    return allHotels.where((h) => h.rating >= 4.0).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black87;
    final subTextColor = isDark ? Colors.white60 : Colors.black54;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 220,
              padding: const EdgeInsets.only(top: 50, left: 20, right: 20, bottom: 20),
              decoration: const BoxDecoration(
                color: Color(0xFF5D5FEF),
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.grid_view_rounded, color: Colors.white, size: 30),
                      ),
                      const Text('UrStay', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                      GestureDetector(
                        onTap: () async {
                          await Navigator.push(context, MaterialPageRoute(builder: (_) => const WishlistScreen()));
                          _syncFavoriteStatus();
                        },
                        child: const CircleAvatar(backgroundColor: Colors.white24, child: Icon(Icons.favorite, color: Colors.white)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 55,
                          decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(15)),
                          child: TextField(
                            controller: searchController,
                            onChanged: _filterHotels,
                            style: const TextStyle(color: Colors.white),
                            decoration: const InputDecoration(prefixIcon: Icon(Icons.search, color: Colors.white), hintText: "Search hotels...", hintStyle: TextStyle(color: Colors.white70), border: InputBorder.none),
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                      GestureDetector(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => ProfileScreen())).then((_) => setState(() {}));
                          },
                          child: Container(height: 55, width: 55, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)), child: const Icon(Icons.tune, color: Color(0xFF5D5FEF)))),
                    ],
                  ),
                ],
              ),
            ),

            if (searchController.text.isNotEmpty)
              _buildSearchResults()
            else
              _buildMainContent(textColor, subTextColor),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchResults() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: searchResults.length,
      itemBuilder: (context, index) {
        return HotelCard(hotel: searchResults[index], onFavoriteToggle: _syncFavoriteStatus);
      },
    );
  }

  Widget _buildMainContent(Color textColor, Color subTextColor) {
    final bestHotels = getBestHotels();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 15),
        SizedBox(
          height: 110,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: cityList.length,
            itemBuilder: (context, index) => _buildCityItem(cityList[index], subTextColor),
          ),
        ),
        _sectionTitle("Best Hotels", textColor),
        SizedBox(
          height: 385,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(left: 15),
            itemCount: bestHotels.length,
            itemBuilder: (context, index) {
              return SizedBox(width: 300, child: HotelCard(hotel: bestHotels[index], onFavoriteToggle: _syncFavoriteStatus));
            },
          ),
        ),
        _sectionTitle("Nearby your location", textColor),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 20),
          itemCount: allHotels.take(5).length,
          itemBuilder: (context, index) => _buildNearbyCard(allHotels[index], textColor),
        ),
      ],
    );
  }

  Widget _sectionTitle(String title, Color color) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
          const Text("See All", style: TextStyle(color: Color(0xFF5D5FEF), fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildCityItem(Map city, Color subColor) {
    final isSelected = selectedCity == city['name'];
    return GestureDetector(
      onTap: () {
        setState(() => selectedCity = city['name']!);
        // FIXED: Variable name 'city' used correctly and propertyType passed as empty string
        Navigator.push(context, MaterialPageRoute(
          builder: (_) => HotelListScreen(
            cityName: city['name']!,
            propertyType: "",
          ),
        ));
      },
      child: Padding(
        padding: const EdgeInsets.only(right: 15),
        child: Column(
          children: [
            Container(
              width: 65, height: 65,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                border: isSelected ? Border.all(color: const Color(0xFF5D5FEF), width: 2) : null,
                image: DecorationImage(image: AssetImage(city['image']!), fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 5),
            Text(city['name']!, style: TextStyle(fontSize: 12, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal, color: isSelected ? const Color(0xFF5D5FEF) : subColor)),
          ],
        ),
      ),
    );
  }

  Widget _buildNearbyCard(HotelModel hotel, Color textColor) {
    return Container(
      height: 120,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]),
      child: Row(
        children: [
          GestureDetector(onTap: () => _navigateToDetail(hotel), child: ClipRRect(borderRadius: BorderRadius.circular(15), child: Image.asset(hotel.coverImage, width: 100, height: 100, fit: BoxFit.cover))),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(onTap: () => _navigateToDetail(hotel), child: Text(hotel.hotelName, maxLines: 1, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: textColor))),
                Text(hotel.location, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                const SizedBox(height: 5),
                Text("₹${hotel.pricePerNight.toInt()}/night", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          IconButton(
            icon: Icon(hotel.isFavorite ? Icons.favorite : Icons.favorite_border, color: hotel.isFavorite ? Colors.red : Colors.grey),
            onPressed: () {
              setState(() {
                hotel.isFavorite = !hotel.isFavorite;
              });
              _syncFavoriteStatus();
            },
          ),
        ],
      ),
    );
  }

  void _navigateToDetail(HotelModel hotel) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(hotel: hotel, onFavoriteToggle: _syncFavoriteStatus),
      ),
    ).then((_) => _syncFavoriteStatus());
  }
}