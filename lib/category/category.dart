import 'package:flutter/material.dart';
import 'package:live_green/home/hotellistscreen.dart';

class Hotel_Category extends StatefulWidget {
  const Hotel_Category({super.key});

  @override
  State<Hotel_Category> createState() => _Hotel_CategoryState();
}

class _Hotel_CategoryState extends State<Hotel_Category> {
  final List<Map<String, dynamic>> propertyTypes = [
    {"name": "Resorts", "icon": Icons.beach_access, "color": Colors.orange},
    {"name": "Villas", "icon": Icons.villa, "color": Colors.blue},
    {"name": "Hotels", "icon": Icons.hotel, "color": Colors.purple},
    {"name": "Apartments", "icon": Icons.apartment, "color": Colors.green},
  ];

  final List<Map<String, String>> cityList = [
    {"name": "Mumbai", "image": "assets/images/city/mumbai.png"},
    {"name": "Goa", "image": "assets/images/city/goa.png"},
    {"name": "Jaipur", "image": "assets/images/city/jaipur.png"},
    {"name": "Surat", "image": "assets/images/city/surat1.png"},
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black87;

    return Scaffold(
      appBar: AppBar(title: const Text("Categories"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Property Types", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 1.3
              ),
              itemCount: propertyTypes.length,
              itemBuilder: (context, index) => _buildTypeCard(propertyTypes[index], isDark),
            ),
            const SizedBox(height: 30),
            const Text("Browse by City", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            ...cityList.map((city) => _buildCityRow(city, isDark, textColor)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeCard(Map type, bool isDark) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(
        builder: (_) => HotelListScreen(cityName: "", propertyType: type['name']),
      )),
      child: Container(
        decoration: BoxDecoration(
            color: isDark ? Colors.white10 : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.black12)
        ),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(type['icon'], color: type['color'], size: 35),
          Text(type['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
        ]),
      ),
    );
  }

  Widget _buildCityRow(Map city, bool isDark, Color textColor) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(
        builder: (_) => HotelListScreen(cityName: city['name']!, propertyType: ""),
      )),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: isDark ? Colors.white10 : Colors.white, borderRadius: BorderRadius.circular(15)),
        child: Row(children: [
          ClipRRect(borderRadius: BorderRadius.circular(10), child: Image.asset(city['image']!, width: 60, height: 60, fit: BoxFit.cover)),
          const SizedBox(width: 15),
          Text(city['name']!, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: textColor)),
          const Spacer(),
          const Icon(Icons.arrow_forward_ios, size: 16),
        ]),
      ),
    );
  }
}