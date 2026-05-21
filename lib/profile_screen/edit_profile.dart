import 'package:flutter/material.dart';
import 'package:live_green/data/app_colors.dart';
import 'package:live_green/data/user_data.dart';

class Edit_Profile extends StatefulWidget {
  const Edit_Profile({super.key});

  @override
  State<Edit_Profile> createState() => _Edit_ProfileState();
}

class _Edit_ProfileState extends State<Edit_Profile> {
  late TextEditingController nameController;
  late TextEditingController lastnameController;
  late TextEditingController dobController;
  late TextEditingController emailController;
  late TextEditingController phoneController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: UserData.firstName);
    lastnameController = TextEditingController(text: UserData.lastName);
    dobController = TextEditingController(text: "21/07/2006");
    emailController = TextEditingController(text: UserData.email);
    phoneController = TextEditingController(text: "+91 95676 92006");
  }

  @override
  void dispose() {
    nameController.dispose();
    lastnameController.dispose();
    dobController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Profile"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Center(
                child: Stack(
                  children: [
                    const CircleAvatar(
                      radius: 70,
                      backgroundImage: AssetImage('assets/images/profile.png'),
                    ),
                    Positioned(
                      bottom: 5,
                      right: 5,
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.blue,
                        child: const Icon(
                          Icons.camera_alt_outlined,
                          size: 20,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              buildThemeTextField("First Name", nameController, null),
              const SizedBox(height: 20),
              buildThemeTextField("Last Name", lastnameController, null),
              const SizedBox(height: 20),
              buildThemeTextField("Date of Birth", dobController, Icons.date_range_sharp),
              const SizedBox(height: 20),
              buildThemeTextField("Email", emailController, Icons.email_outlined),
              const SizedBox(height: 20),
              buildThemeTextField("Phone Number", phoneController, Icons.phone),

              const SizedBox(height: 40),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    UserData.firstName = nameController.text;
                    UserData.lastName = lastnameController.text;
                    UserData.email = emailController.text;
                  });

                  Navigator.pop(context, true);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Update',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildThemeTextField(String hint, TextEditingController controller, IconData? icon) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2C2C2C) : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: controller,
        style: TextStyle(
          color: isDark ? Colors.white : Colors.black,
          fontSize: 16,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: isDark ? Colors.white54 : Colors.black54),
          prefixIcon: icon != null
              ? Icon(icon, color: isDark ? Colors.white70 : Colors.black54)
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        ),
      ),
    );
  }
}