import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart'; // Add this dependency in pubspec.yaml

import '../main.dart';
import 'login.dart';

class AccountSecurityPage extends StatefulWidget {
  @override
  _AccountSecurityPageState createState() => _AccountSecurityPageState();
}

class _AccountSecurityPageState extends State<AccountSecurityPage> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  User? _user;
  bool _is2FAEnabled = false;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() {
    _user = _auth.currentUser;
    if (_user != null) {
      setState(() {
        _is2FAEnabled = false; // We cannot directly access 2FA status in the app.
      });
    }
  }

  Future<void> _logout(BuildContext context) async {
    await _auth.signOut();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  Future<void> _resetPassword() async {
    if (_user?.email != null) {
      await _auth.sendPasswordResetEmail(email: _user!.email!);
      _showSnackbar("Password reset link sent to your email.");
    }
  }

  void _enable2FA() async {
    // This is the URL to the Firebase console where the user can enable 2FA
    const url = 'https://console.firebase.google.com/project/your_project_id/authentication/users'; // Replace with your Firebase project ID

    if (await canLaunch(url)) {
      await launch(url);
    } else {
      _showSnackbar("Could not launch the link to enable 2FA.");
    }
  }

  void _showSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_outlined, color: Colors.white),
        ),
        title: Text("Account & Security",
            style: GoogleFonts.oswald(fontSize: 22, color: Colors.white)),
        backgroundColor: Colors.red.shade900,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// **User Profile Info**
            CircleAvatar(
              radius: 45,
              backgroundImage: _user?.photoURL != null
                  ? NetworkImage(_user!.photoURL!)
                  : const AssetImage('assets/images/default_avatar.png')
              as ImageProvider,
            ),
            const SizedBox(height: 10),
            Text(_user?.displayName ?? "Guest User",
                style: GoogleFonts.oswald(fontSize: 18, color: Colors.white)),
            Text(_user?.email ?? "No Email",
                style: GoogleFonts.lato(fontSize: 14, color: Colors.white70)),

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

            /// **Change Password**
            _buildSettingItem(
              icon: Icons.lock_outline,
              title: "Change Password",
              trailing: TextButton(
                onPressed: _resetPassword,
                child: const Text("Reset", style: TextStyle(color: Colors.white70)),
              ),
            ),

            /// **2FA Guide**
            _buildSettingItem(
              icon: Icons.verified_user,
              title: "Two-Factor Authentication",
              trailing: ElevatedButton(
                onPressed: _enable2FA,
                child: const Text("Enable 2FA", style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade900,
                ),
              ),
            ),

            const SizedBox(height: 30),

            /// **Logout Button**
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
      ),
    );
  }

  Widget _buildSettingItem({required IconData icon, required String title, Widget? trailing}) {
    return ListTile(
      leading: Icon(icon, color: Colors.red.shade500),
      title: Text(title, style: GoogleFonts.lato(fontSize: 16, color: Colors.white70)),
      trailing: trailing,
      onTap: () {},
    );
  }
}
