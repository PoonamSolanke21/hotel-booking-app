import 'package:flutter/material.dart';
import 'package:live_green/bookigs/bookigs.dart';
import 'package:live_green/data/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:live_green/data/user_data.dart';
import 'package:live_green/profile_screen/edit_profile.dart';
import 'package:live_green/profile_screen/privacy_policy.dart';
import 'package:live_green/profile_screen/terms_conditions.dart';
import 'package:live_green/sing_in/singin_one.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return AlertDialog(
          // --- UPDATED: Cool Dark Background ---
          backgroundColor: isDark ? Theme.of(context).cardColor : Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          title: Text(
            "Logout",
            style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black),
          ),
          content: Text(
            "Are you sure you want to log out?",
            style: TextStyle(color: isDark ? Colors.white70 : Colors.black87),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const SingIn_One()),
                      (route) => false,
                );
              },
              child: const Text("Logout", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final textColor = isDark ? Colors.white : Colors.black;
    final headerColor = isDark ? theme.scaffoldBackgroundColor : const Color(0xFF5D5FEF);
    final cardColor = theme.cardColor;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  height: 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: headerColor, // Dynamic Header Color
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(40),
                      bottomRight: Radius.circular(40),
                    ),
                  ),
                  child: SafeArea(
                    child: Text(
                      'My Profile',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: isDark ? textColor : Colors.white,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 85,
                  child: Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: theme.scaffoldBackgroundColor, width: 4),
                        ),
                        child: const CircleAvatar(
                          radius: 60,
                          backgroundColor: Colors.grey,
                          backgroundImage: AssetImage('assets/images/pic/img_6.png'),
                        ),
                      ),
                      const Positioned(
                        bottom: 5,
                        right: 5,
                        child: CircleAvatar(
                          radius: 18,
                          backgroundColor:Colors.blueAccent,
                          child: Icon(Icons.edit, size: 18, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),

            Text(
              "${UserData.firstName} ${UserData.lastName}",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22, color: textColor),
            ),
            Text(
              UserData.email,
              style: TextStyle(color: isDark ? Colors.white60 : Colors.grey[600], fontSize: 14),
            ),

            const SizedBox(height: 30),

            _profileMenuCard(
              context,
              children: [
                _profileRow(context, icon: Icons.person_outline_rounded, title: 'Edit Profile', onTap: () async {
                  final result = await Navigator.push(context, MaterialPageRoute(builder: (context) => const Edit_Profile()));
                  if (result == true) setState(() {});
                }),
                _profileRow(context, icon: Icons.calendar_month_outlined, title: 'My Bookings', onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const BookingsScreen()));
                }),
                _profileRow(context, icon: Icons.lock_outline_rounded, title: 'Privacy Policy', onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const Privacy_Policy()));
                }),
                _profileRow(context, icon: Icons.help_outline_rounded, title: 'Help Center', onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const Terms_Conditions()));
                }),
              ],
            ),

            const SizedBox(height: 20),

            _profileMenuCard(
              context,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                  child: Row(
                    children: [
                      Icon(Icons.dark_mode_outlined, color: isDark ? const Color(0xFF5D5FEF) : Colors.black54),
                      const SizedBox(width: 15),
                      Text('Dark Mode', style: TextStyle(fontSize: 16, color: textColor)),
                      const Spacer(),
                      Switch(
                        activeColor: const Color(0xFF5D5FEF),
                        value: themeProvider.getThemeValue(),
                        onChanged: (value) {
                          context.read<ThemeProvider>().updateTheme(value: value);
                        },
                      ),
                    ],
                  ),
                ),
                _profileRow(
                  context,
                  icon: Icons.logout,
                  title: 'Logout',
                  textColor: Colors.redAccent,
                  onTap: () => _showLogoutDialog(context),
                ),
              ],
            ),

            const SizedBox(height: 20),
            Text("App Version 1.0.0", style: TextStyle(color: isDark ? Colors.white24 : Colors.grey[400], fontSize: 12)),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _profileMenuCard(BuildContext context, {required List<Widget> children}) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: theme.cardColor, // Updated to Theme cardColor
        borderRadius: BorderRadius.circular(25),
        border: isDark ? Border.all(color: Colors.white.withOpacity(0.05)) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.2 : 0.05),
            blurRadius: 15,
            offset: const Offset(0, 8),
          )
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _profileRow(BuildContext context, {required IconData icon, required String title, required VoidCallback onTap, Color? textColor}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: (textColor ?? const Color(0xFF5D5FEF)).withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: textColor ?? (isDark ? const Color(0xFF5D5FEF) : const Color(0xFF5D5FEF)), size: 22),
      ),
      title: Text(
        title,
        style: TextStyle(fontSize: 16, color: textColor ?? (isDark ? Colors.white : Colors.black87), fontWeight: FontWeight.w500),
      ),
      trailing: Icon(Icons.chevron_right, color: isDark ? Colors.white24 : Colors.grey[400], size: 20),
      contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 2),
    );
  }
}