class ReviewModel {
  final String userName;
  final String userImage;
  final String date;
  final int userRating;
  final String comment;

  ReviewModel({
    required this.userName,
    required this.userImage,
    required this.date,
    required this.userRating,
    required this.comment,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      userName: json['userName']?.toString() ?? '',
      userImage: json['userImage']?.toString() ?? '',
      date: json['date']?.toString() ?? '',
      userRating: (json['userRating'] as num?)?.toInt() ?? 0,
      comment: json['comment']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userName': userName,
      'userImage': userImage,
      'date': date,
      'userRating': userRating,
      'comment': comment,
    };
  }
}

// 2. Hotel Model
class HotelModel {
  final String hotelId;
  final String hotelName;
  final String location;
  final String propertyType;
  final double rating;
  final int reviews;
  final double pricePerNight;
  final int guests;
  final int bedrooms;
  final int beds;
  final int bathrooms;
  final String overview;
  final String coverImage;
  final List<String> photos;
  bool isFavorite;
  final List<ReviewModel> reviewsList;

  HotelModel({
    required this.hotelId,
    required this.hotelName,
    required this.location,
    required this.propertyType,
    required this.rating,
    required this.reviews,
    required this.pricePerNight,
    required this.guests,
    required this.bedrooms,
    required this.beds,
    required this.bathrooms,
    required this.overview,
    required this.coverImage,
    required this.photos,
    required this.reviewsList,
    this.isFavorite = false,
  });

  factory HotelModel.fromJson(Map<String, dynamic> json) {
    return HotelModel(
      hotelId: json['hotelId']?.toString() ?? '',
      hotelName: json['hotelName']?.toString() ?? '',
      location: json['location']?.toString() ?? '',
      propertyType: json['propertyType']?.toString() ?? 'Hotels',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviews: (json['reviews'] as num?)?.toInt() ?? 0,
      pricePerNight: (json['pricePerNight'] as num?)?.toDouble() ?? 0.0,
      guests: (json['guests'] as num?)?.toInt() ?? 0,
      bedrooms: (json['bedrooms'] as num?)?.toInt() ?? 0,
      beds: (json['beds'] as num?)?.toInt() ?? 0,
      bathrooms: (json['bathrooms'] as num?)?.toInt() ?? 0,
      overview: json['overview']?.toString() ?? '',
      coverImage: json['coverImage']?.toString() ?? '',
      photos: json['photos'] != null ? List<String>.from(json['photos']) : [],
      isFavorite: json['isFavorite'] ?? false,
      reviewsList: json['reviewsList'] != null
          ? (json['reviewsList'] as List)
          .map((i) => ReviewModel.fromJson(i))
          .toList()
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'hotelId': hotelId,
      'hotelName': hotelName,
      'location': location,
      'propertyType': propertyType,
      'rating': rating,
      'reviews': reviews,
      'pricePerNight': pricePerNight,
      'guests': guests,
      'bedrooms': bedrooms,
      'beds': beds,
      'bathrooms': bathrooms,
      'overview': overview,
      'coverImage': coverImage,
      'photos': photos,
      'isFavorite': isFavorite,
      'reviewsList': reviewsList.map((v) => v.toJson()).toList(),
    };
  }
}