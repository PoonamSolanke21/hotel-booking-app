import 'package:flutter/material.dart';
import 'package:live_green/sing_in/singin_one.dart';
import 'package:live_green/data/app_colors.dart';

class Boarding_Three extends StatefulWidget {
  const Boarding_Three({super.key});

  @override
  State<Boarding_Three> createState() => _Boarding_ThreeState();
}

class _Boarding_ThreeState extends State<Boarding_Three> {

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(const AssetImage('assets/images/start_3.png'), context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 510,
            width: double.infinity,
            child: Image.asset(
              'assets/images/start_3.png',
              fit: BoxFit.cover,
              gaplessPlayback: true,
            ),
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildSmallDot(),
              const SizedBox(width: 5),
              _buildSmallDot(),
              const SizedBox(width: 5),
              Container(
                width: 80,
                height: 8,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          const Center(
            child: Text(
              'Giving the best deal',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
                fontSize: 30,
              ),
            ),
          ),
          const Center(
            child: Text(
              'just for you',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 30,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Center(
            child: Text(
              'it is a long established fact that a reader will be',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
          ),
          const Center(
            child: Text(
              'distracted by the readable content.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
          ),

          const Spacer(),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SingIn_One()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 5,
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Get Started',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 10),
                  Icon(Icons.arrow_forward, size: 25),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSmallDot() {
    return Container(
      width: 27,
      height: 8,
      decoration: BoxDecoration(
        color: Colors.grey.shade400,
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}