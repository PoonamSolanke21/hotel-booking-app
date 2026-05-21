import 'package:live_green/forget_password/forgetpassword_three.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Forgetpassword_Two extends StatelessWidget {
  final TextEditingController box1 = TextEditingController();
  final TextEditingController box2 = TextEditingController();
  final TextEditingController box3 = TextEditingController();
  final TextEditingController box4 = TextEditingController();

  Forgetpassword_Two({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF121212) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black;
    final subTextColor = isDark ? Colors.grey.shade400 : Colors.grey.shade600;
    final boxColor = isDark ? const Color(0xFF1E1E1E) : Colors.grey.shade200;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: Text(
          'Verification',
          style: TextStyle(fontWeight: FontWeight.bold, color: textColor),
        ),
        backgroundColor: bgColor,
        elevation: 0,
        iconTheme: IconThemeData(color: textColor),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

          ]
        ),
      ),
    );
  }

  Widget otpBox(BuildContext context, TextEditingController controller, {required bool first, last}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: 65,
      width: 65,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.grey.shade800 : Colors.grey.shade300),
      ),
      alignment: Alignment.center,
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 1,
        onChanged: (value) {
          if (value.length == 1 && last == false) {
            FocusScope.of(context).nextFocus(); // Auto jump to next box
          }
          if (value.isEmpty && first == false) {
            FocusScope.of(context).previousFocus(); // Backspace jump back
          }
        },
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black),
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
        ],
        decoration: const InputDecoration(
          border: InputBorder.none,
          counterText: "",
        ),
      ),
    );
  }
}