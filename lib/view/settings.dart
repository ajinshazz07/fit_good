import 'package:firebase_auth/firebase_auth.dart';
import 'package:fit_good/view/homescreen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../main.dart';
import 'account_and_securitypage.dart';
import 'login.dart';

class SettingsPage extends StatefulWidget {
  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notificationsEnabled = true;
  String _selectedLanguage = "English"; // Default Language

  /// **Logout Function**
  Future<void> _logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  /// **Language Selection Dialog**
  void _changeLanguage() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Select Language"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: ["English", "Spanish", "French", "German"]
                .map((lang) => RadioListTile(
              title: Text(lang),
              value: lang,
              groupValue: _selectedLanguage,
              onChanged: (value) {
                setState(() {
                  _selectedLanguage = value.toString();
                });
                Navigator.pop(context);
              },
            ))
                .toList(),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (BuildContext context) {
                return HomeScreen();
              }),
            );
          },
          icon: const Icon(Icons.arrow_back_outlined, color: Colors.white),
        ),
        title: Text("Settings",
            style: GoogleFonts.oswald(fontSize: 22, color: Colors.white)),
        backgroundColor: Colors.red.shade900,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          /// **Profile Section**
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 45,
                  backgroundImage: user?.photoURL != null
                      ? NetworkImage(user!.photoURL!)
                      : const AssetImage('assets/images/default_avatar.png')
                  as ImageProvider,
                ),
                const SizedBox(height: 10),
                Text(user?.displayName ?? "Guest User",
                    style: GoogleFonts.oswald(fontSize: 18, color: Colors.white)),
                Text(user?.email ?? "No Email",
                    style: GoogleFonts.lato(fontSize: 14, color: Colors.white70)),
              ],
            ),
          ),
          const SizedBox(height: 20),

          /// **Theme Toggle**
          _buildSettingItem(
            icon: Icons.dark_mode,
            title: "Dark Mode",
            trailing: Switch(
              value: themeProvider.isDarkTheme,
              activeColor: Colors.red,
              onChanged: (value) => themeProvider.toggleTheme(),
            ),
          ),

          /// **Notification Toggle**
          _buildSettingItem(
            icon: Icons.notifications,
            title: "Notifications",
            trailing: Switch(
              value: _notificationsEnabled,
              activeColor: Colors.red,
              onChanged: (value) {
                setState(() {
                  _notificationsEnabled = value;
                });
              },
            ),
          ),

          /// **Language Selection**
          _buildSettingItem(
            icon: Icons.language,
            title: "Language",
            trailing: TextButton(
              onPressed: _changeLanguage,
              child: Text(_selectedLanguage, style: const TextStyle(color: Colors.white70)),
            ),
          ),

          /// **Account & Security (Now navigates to AccountSecurityPage)**
          _buildSettingItem(
            icon: Icons.security,
            title: "Account & Security",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AccountSecurityPage()),
              );
            },
          ),

          /// **Storage & Data**
          _buildSettingItem(icon: Icons.storage, title: "Storage & Data"),

          /// **Logout Button**
          const SizedBox(height: 30),
          Center(
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade900,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
              icon: const Icon(Icons.logout, color: Colors.white),
              label: const Text("Logout", style: TextStyle(color: Colors.white)),
              onPressed: () => _logout(context),
            ),
          ),
        ],
      ),
    );
  }

  /// **Reusable Setting Item Widget**
  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.red.shade500),
      title: Text(title, style: GoogleFonts.lato(fontSize: 16, color: Colors.white70)),
      trailing: trailing,
      onTap: onTap,
    );
  }
}
