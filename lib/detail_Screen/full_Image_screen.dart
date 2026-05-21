import 'package:flutter/material.dart';

class FullImageScreen extends StatelessWidget {
  final List<String> photos;
  final int startIndex;

  const FullImageScreen({
    super.key,
    required this.photos,
    required this.startIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [


          PageView.builder(
            controller: PageController(initialPage: startIndex),
            itemCount: photos.length,
            itemBuilder: (context, index) {
              return InteractiveViewer(
                child: Center(
                  child: Image.asset(
                    photos[index],
                    fit: BoxFit.contain,
                  ),
                ),
              );
            },
          ),


          Positioned(
            top: 40,
            left: 16,
            child: IconButton(
              icon: const Icon(Icons.close,
                  color: Colors.white, size: 30),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }
}
