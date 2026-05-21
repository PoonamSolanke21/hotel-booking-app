import 'package:live_green/forget_password/forgetpassword_four.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:live_green/data/app_colors.dart';

class ForgetpasswordThree extends StatefulWidget {
  final String userEmail;
  const ForgetpasswordThree({super.key, required this.userEmail});

  @override
  State<ForgetpasswordThree> createState() => _ForgetpasswordThreeState();
}

class _ForgetpasswordThreeState extends State<ForgetpasswordThree> {
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  bool _isObscure = true;
  bool _isLoading = false;

  Future<void> handlePasswordReset() async {
    if (newPasswordController.text.isEmpty || confirmPasswordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill both fields")),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      User? user = FirebaseAuth.instance.currentUser;

      if (user != null) {
        await user.updatePassword(newPasswordController.text.trim());
      } else {
        await FirebaseAuth.instance.sendPasswordResetEmail(email: widget.userEmail);
      }

      if (!mounted) return;

      Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const ForgetPassword_Four())
      );

    } on FirebaseAuthException catch (e) {
      if (e.code == 'requires-recent-login') {
        await FirebaseAuth.instance.sendPasswordResetEmail(email: widget.userEmail);
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const ForgetPassword_Four())
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message ?? "Error occurred")),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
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
        title: Text('Reset Password', style: TextStyle(fontWeight:FontWeight.bold,color: textColor)),
        backgroundColor: bgColor,
        elevation: 0,
        iconTheme: IconThemeData(color: textColor),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: AppColors.primary))
          : SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Image.asset("assets/images/forget_password/forget_password_three.png", height: 250),
            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Set New Password",
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: textColor)),
                  const SizedBox(height: 8),
                  Text("Since you are logged out, we will send a secure reset link to ${widget.userEmail}",
                      style: TextStyle(color: subTextColor)),
                ],
              ),
            ),

            _buildInput(newPasswordController, "New Password", inputBg, textColor, subTextColor),
            _buildInput(confirmPasswordController, "Confirm Password", inputBg, textColor, subTextColor),

            const SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ElevatedButton(
                onPressed: handlePasswordReset,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text("Reset Password",
                    style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInput(TextEditingController controller, String hint, Color bg, Color text, Color subText) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
        child: TextField(
          controller: controller,
          obscureText: _isObscure,
          style: TextStyle(color: text),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: subText.withOpacity(0.5)),
            prefixIcon: Icon(Icons.lock_outline, color: subText),
            suffixIcon: IconButton(
              icon: Icon(_isObscure ? Icons.visibility_off : Icons.visibility, color: subText),
              onPressed: () => setState(() => _isObscure = !_isObscure),
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 15),
          ),
        ),
      ),
    );
  }
}