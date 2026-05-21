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
      userName: json['userName'] ?? '',
      userImage: json['userImage'] ?? '',
      date: json['date'] ?? '',
      userRating: json['userRating'] ?? 0,
      comment: json['comment'] ?? '',
    );
  }
}