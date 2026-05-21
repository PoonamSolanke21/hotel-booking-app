import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/hotel_model.dart';

class HotelService {
  static List<HotelModel> allHotels = [];

  static Future<List<HotelModel>> loadHotels() async {
    if (allHotels.isNotEmpty) return allHotels;

    try {
      final String hotelRes = await rootBundle.loadString('assets/data/hotels.json');
      final List<dynamic> hotelData = json.decode(hotelRes);

      List<ReviewModel> fallbackReviews = [];
      try {
        final String reviewRes = await rootBundle.loadString('assets/data/reviewsList.json');
        final List<dynamic> reviewData = json.decode(reviewRes);
        fallbackReviews = reviewData.map((i) => ReviewModel.fromJson(i)).toList();
      } catch (e) {
        print("Note: reviewsList.json not found, using empty list.");
      }
      allHotels = hotelData.map((jsonItem) {
        return HotelModel.fromJson(jsonItem);
      }).toList();

      print("Success: Loaded ${allHotels.length} hotels");
      return allHotels;
    } catch (e) {
      print("CRITICAL ERROR in hotels.json: $e");
      return [];
    }
  }
}