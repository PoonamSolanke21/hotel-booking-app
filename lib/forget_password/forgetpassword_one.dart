import 'package:live_green/forget_password/forgetpassword_three.dart';
import 'package:live_green/register/register_one.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:live_green/data/app_colors.dart';

class ForgetpasswordOne extends StatefulWidget {
  const ForgetpasswordOne({super.key});

  @override
  State<ForgetpasswordOne> createState() => _ForgetpasswordOneState();
}

class _ForgetpasswordOneState extends State<ForgetpasswordOne> {
  final TextEditingController emailCtrl = TextEditingController();

  Future<void> sendResetLink() async {
    String email = emailCtrl.text.trim();

    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter your email.")),
      );
      return;
    }

    try {
      // Firebase ko link bhejne ka order dena
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Password reset link sent to your email!")),
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ForgetpasswordThree(
            userEmail: email,
          ),
        ),
      );

    } catch (e) {
      String errorMsg = "Something went wrong";
      if (e.toString().contains("user-not-found")) {
        errorMsg = "Email is not registered.";
      } else {
        errorMsg = e.toString();
      }

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMsg)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF121212) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black;
    final subTextColor = isDark ? Colors.grey.shade400 : Colors.grey.shade600;
    final inputBg = isDark ? const Color(0xFF1E1E1E) : Colors.grey.shade200;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: Text('Forget Password', style: TextStyle(fontWeight: FontWeight.bold, color: textColor)),
        backgroundColor: bgColor,
        elevation: 0,
        iconTheme: IconThemeData(color: textColor),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 7),
            SizedBox(
              height: 280,
              width: double.infinity,
              child: Image.asset("assets/images/forget_password/forget_password_one.png"),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text("Password Recovery", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: textColor)),
            ),
            const SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text("Enter your email to recover your password.", style: TextStyle(fontSize: 15, color: subTextColor)),
            ),
            const SizedBox(height: 35),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                height: 60,
                padding: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: inputBg,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: isDark ? Colors.grey.shade800 : Colors.transparent),
                ),
                child: TextField(
                  controller: emailCtrl,
                  style: TextStyle(color: textColor),
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    icon: Icon(Icons.email_outlined, color: subTextColor),
                    border: InputBorder.none,
                    hintText: "Email address",
                    hintStyle: TextStyle(color: isDark ? Colors.grey.shade600 : Colors.grey),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 60),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ElevatedButton(
                onPressed: sendResetLink,
                style: ElevatedButton.styleFrom(
                  backgroundColor:AppColors.primary,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Next', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account? ", style: TextStyle(color: subTextColor)),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => Register()));
                    },
                    child: const Text("Sign up", style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}