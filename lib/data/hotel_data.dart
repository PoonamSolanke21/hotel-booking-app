import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/hotel_model.dart';

Future<List<HotelModel>> loadHotels() async {
  try {
    final String response = await rootBundle.loadString('assets/data/hotels.json');

    final List<dynamic> data = json.decode(response);

    List<HotelModel> hotels = data.map((e) => HotelModel.fromJson(e)).toList();

    print("Total Hotels Loaded: ${hotels.length}");
    if (hotels.isNotEmpty) {
      print("First Hotel Reviews: ${hotels[0].reviewsList.length}");
    }

    return hotels;
  } catch (e) {
    print("Error Loading JSON: $e");
    return [];
  }
}