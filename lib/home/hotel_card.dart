import 'package:flutter/material.dart';
import '../models/hotel_model.dart';
import 'package:live_green/detail_Screen/detail_screen.dart';

class HotelCard extends StatefulWidget {
  final HotelModel hotel;
  final VoidCallback? onFavoriteToggle;

  const HotelCard({super.key, required this.hotel, this.onFavoriteToggle});

  @override
  State<HotelCard> createState() => _HotelCardState();
}

class _HotelCardState extends State<HotelCard> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final cardBgColor = isDark ? const Color(0xFF1E1E2C) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black;
    final subTextColor = isDark ? Colors.white60 : Colors.black54;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        color: cardBgColor,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          if (!isDark)
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailScreen(
                        hotel: widget.hotel, // widget.hotel use karein
                        onFavoriteToggle: () {
                          // Jab Detail screen se toggle ho, tab card refresh ho
                          setState(() {});
                          if (widget.onFavoriteToggle != null) widget.onFavoriteToggle!();
                        },
                      ),
                    ),
                  );
                },
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
                  child: Image.asset(
                    widget.hotel.coverImage,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              // Favorite Button
              Positioned(
                top: 15,
                right: 15,
                child: GestureDetector(
                  onTap: () {
                    setState(() => widget.hotel.isFavorite = !widget.hotel.isFavorite);
                    if (widget.onFavoriteToggle != null) widget.onFavoriteToggle!();
                  },
                  child: CircleAvatar(
                    backgroundColor: Colors.black38,
                    child: Icon(
                      widget.hotel.isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: widget.hotel.isFavorite ? Colors.red : Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 18),
                    const SizedBox(width: 5),
                    Text(
                      "${widget.hotel.rating} (${widget.hotel.reviews} Reviews)",
                      style: TextStyle(color: subTextColor, fontSize: 13),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  widget.hotel.hotelName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: textColor),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Icon(Icons.location_on, size: 16, color: subTextColor),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        widget.hotel.location,
                        style: TextStyle(color: subTextColor),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                RichText(
                  text: TextSpan(
                    style: TextStyle(color: textColor, fontSize: 22, fontWeight: FontWeight.bold),
                    children: [
                      TextSpan(text: "₹${widget.hotel.pricePerNight.toInt()}"),
                      TextSpan(
                        text: "/night",
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.normal, color: subTextColor),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}