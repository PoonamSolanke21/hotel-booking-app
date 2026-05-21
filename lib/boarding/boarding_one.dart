
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:live_green/boarding/boarding_three.dart';
import 'package:live_green/boarding/boarding_two.dart';
import 'package:live_green/data/app_colors.dart';

class OnBoardingOne extends StatefulWidget {
  @override
  State<OnBoardingOne> createState() => _OnBoardingOneState();
}

class _OnBoardingOneState extends State<OnBoardingOne> {

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(const AssetImage('assets/images/start_1.png'), context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
              height: 510,
              width: double.infinity,
              child: Image.asset(
                'assets/images/start_1.png',
                fit: BoxFit.cover,
                gaplessPlayback: true,
              )),
          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80,
                height: 8,
                decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(20)),
              ),
              const SizedBox(width: 5),
              _buildSmallDot(),
              const SizedBox(width: 5),
              _buildSmallDot(),
            ],
          ),

          const SizedBox(height: 20),

          const Center(
            child: Text('Easy way to book',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30, fontStyle: FontStyle.italic)),
          ),
          const Center(
            child: Text('hotels with us',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30, fontStyle: FontStyle.italic)),
          ),
          const SizedBox(height: 10),
          const Center(
            child: Text('It is a long established fact that a reader will be',
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey, fontSize: 14)),
          ),
          const Center(
            child: Text('distracted by the readable content.',
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey, fontSize: 14)),
          ),

          const Spacer(),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => Boarding_Three()));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      elevation: 0,
                      side: BorderSide(color: Colors.grey.shade200),
                      minimumSize: const Size(0, 55),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                    child: const Text('Skip', style: TextStyle(fontSize: 18)),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => Boarding_Two()));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(0, 55),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                    child: const Text('Next', style: TextStyle(fontSize: 18)),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSmallDot() {
    return Container(
      width: 27,
      height: 8,
      decoration: BoxDecoration(
          color: Colors.grey.shade300, borderRadius: BorderRadius.circular(20)),
    );
  }
}
