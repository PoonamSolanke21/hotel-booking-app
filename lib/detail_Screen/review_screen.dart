import 'package:flutter/material.dart';
import 'package:live_green/models/hotel_model.dart';

class ReviewScreen extends StatefulWidget {
  final HotelModel hotel;
  const ReviewScreen({super.key, required this.hotel});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  List<ReviewModel> allReviews = [];
  List<ReviewModel> filteredReviews = [];
  int selectedStarFilter = 0;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    allReviews = widget.hotel.reviewsList;
    filteredReviews = allReviews;
  }

  void _filterReviews(int star) {
    setState(() {
      selectedStarFilter = star;
      if (star == 0) {
        filteredReviews = allReviews;
      } else {
        filteredReviews = allReviews.where((r) => r.userRating == star).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text("Reviews", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              children: [
                Text("${widget.hotel.rating}", style: const TextStyle(fontSize: 55, fontWeight: FontWeight.bold)),
                const SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: List.generate(5, (index) => Icon(
                        Icons.star,
                        color: index < widget.hotel.rating.floor() ? Colors.amber : Colors.grey[300],
                        size: 28,
                      )),
                    ),
                    Text("${allReviews.length} Reviews", style: const TextStyle(color: Colors.grey, fontSize: 16)),
                  ],
                )
              ],
            ),
          ),

          // Filters
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              children: [
                _buildStarChip("All", 0),
                _buildStarChip("5 ★", 5),
                _buildStarChip("4 ★", 4),
                _buildStarChip("3 ★", 3),
                _buildStarChip("2 ★", 2),
                _buildStarChip("1 ★", 1),
              ],
            ),
          ),

          const Divider(height: 1),

          Expanded(
            child: filteredReviews.isEmpty
                ? Center(child: Text("No $selectedStarFilter star reviews yet for 2025"))
                : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              itemCount: filteredReviews.length,
              itemBuilder: (context, index) => _buildReviewTile(filteredReviews[index]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStarChip(String label, int starValue) {
    bool isSelected = selectedStarFilter == starValue;
    return GestureDetector(
      onTap: () => _filterReviews(starValue),
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF5D5FEF) : Colors.grey[100],
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: isSelected ? const Color(0xFF5D5FEF) : Colors.grey[300]!),
        ),
        child: Text(
          label,
          style: TextStyle(color: isSelected ? Colors.white : Colors.black, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  Widget _buildReviewTile(ReviewModel review) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: const Color(0xFFF0F0F0),
                backgroundImage: review.userImage.isNotEmpty ? AssetImage(review.userImage) : null,
                child: review.userImage.isEmpty ? const Icon(Icons.person, color: Colors.grey) : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(review.userName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Row(
                          children: List.generate(5, (i) => Icon(
                            Icons.star,
                            size: 14,
                            color: i < review.userRating ? Colors.amber : Colors.grey[200],
                          )),
                        ),
                      ],
                    ),
                    Text(review.date, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(review.comment, style: const TextStyle(color: Colors.black87, height: 1.5, fontSize: 14)),
        ],
      ),
    );
  }
}