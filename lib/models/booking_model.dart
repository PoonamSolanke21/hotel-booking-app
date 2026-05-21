String? activeCoupon;

class Booking {
  final String? bookingId;
  final String? hotelName;
  final String? location;
  final String? dateRange;
  final String? imagePath;
  final double totalPrice;
  final double rating;
  final String paymentMethod;

  String? status;
  final String? dateTime;
  final int? totalReviews;

  Booking({
    this.bookingId,
    this.hotelName,
    this.location,
    this.dateRange,
    this.imagePath,
    required this.totalPrice,
    this.rating = 0.0,
    required this.paymentMethod,
    this.status = "Confirmed",
    this.dateTime,
    this.totalReviews = 0,
  });
}

List<Booking> globalBookings = [];