import 'package:flutter/cupertino.dart';
import 'package:live_green/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:live_green/profile_screen/profilescreen.dart';
import 'package:live_green/bookigs/bookigs.dart';
import 'package:live_green/models/hotel_model.dart';
import 'package:live_green/category/category.dart';
import 'package:live_green/data/hotel_data.dart';
import 'package:live_green/offersscreen/offers_screen.dart';
import 'package:live_green/data/hotel_service.dart';

class MyHomePage extends StatefulWidget {
  final int initialIndex;
  MyHomePage({super.key, this.initialIndex = 0});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int currentIndex = 0;
  late Future<List<HotelModel>> _futureProducts;

  @override
  void initState() {
    super.initState();
    _futureProducts = HotelService.loadHotels();
    currentIndex = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    // --- THEME LOGIC ---
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final navBgColor = Theme.of(context).cardColor; // Dark mode mein slate/grey color lega
    const activeColor = Color(0xFF5D5FEF); // Aapka primary blue color

    return FutureBuilder<List<HotelModel>>(
      future: _futureProducts,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator(color: activeColor)),
          );
        } else if (snapshot.hasError) {
          return const Scaffold(
            body: Center(child: Text("Error loading data")),
          );
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Scaffold(
            body: Center(child: Text("No data found")),
          );
        } else {
          // List of screens
          final List<Widget> screens = [
            const HomeScreen(),
            const Hotel_Category(),
            const BookingsScreen(),
            const OffersScreen(),
            const ProfileScreen(),
          ];

          return WillPopScope(
            onWillPop: () async {
              if (currentIndex == 0) {
                return true;
              } else {
                setState(() => currentIndex = 0);
                return false;
              }
            },
            child: Scaffold(
              body: screens[currentIndex],
              // --- UPDATED BOTTOM NAVIGATION BAR ---
              bottomNavigationBar: Container(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(isDark ? 0.3 : 0.1),
                      blurRadius: 20,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: BottomNavigationBar(
                  currentIndex: currentIndex,
                  backgroundColor: navBgColor, // Theme adaptive background
                  selectedItemColor: activeColor, // Consistent primary color
                  unselectedItemColor: isDark ? Colors.white38 : Colors.grey,
                  showSelectedLabels: true,
                  showUnselectedLabels: true,
                  selectedFontSize: 12,
                  unselectedFontSize: 12,
                  type: BottomNavigationBarType.fixed,
                  onTap: (index) => setState(() => currentIndex = index),
                  items: const [
                    BottomNavigationBarItem(
                        icon: Icon(Icons.home_outlined),
                        activeIcon: Icon(Icons.home_rounded),
                        label: "Home"),
                    BottomNavigationBarItem(
                        icon: Icon(Icons.grid_view_outlined),
                        activeIcon: Icon(Icons.grid_view_rounded),
                        label: "Category"),
                    BottomNavigationBarItem(
                        icon: Icon(Icons.assignment_outlined),
                        activeIcon: Icon(Icons.assignment_rounded),
                        label: "Booking"),
                    BottomNavigationBarItem(
                        icon: Icon(Icons.percent_outlined),
                        activeIcon: Icon(Icons.percent_rounded),
                        label: "Offers"),
                    BottomNavigationBarItem(
                        icon: Icon(Icons.person_outline_rounded),
                        activeIcon: Icon(Icons.person_rounded),
                        label: "Profile"),
                  ],
                ),
              ),
            ),
          );
        }
      },
    );
  }
}