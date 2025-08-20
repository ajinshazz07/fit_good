import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fit_good/view/profile.dart';
import 'package:fit_good/view/dashboard_pages/shoppage.dart';
import 'package:fit_good/view/dashboard_pages/workoutscreen.dart';
import 'package:fit_good/view/settings.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../main.dart';
import 'dashboard_pages/bmicalculator.dart';
import 'dashboard_pages/homepage.dart';
import 'login.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DateTime? selectedDate;
  int _currentIndex = 0; // Index for bottom navigation
  final User? user = FirebaseAuth.instance.currentUser; // Get authenticated user

  final List<Widget> _pages = [
    HomePage(),
    WorkoutScreen(),
    BMICalculatorScreen(),
    ShoppingScreen(),
  ];

  Future<void> _logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.black,
          title: const Text("Logout", style: TextStyle(color: Colors.white)),
          content: const Text(
            "Are you sure you want to log out?",
            style: TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Cancel", style: TextStyle(color: Colors.white)),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _logout(context);
              },
              child: const Text("Logout", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.red.shade900,
        title: Text(
          'Fit Good',
          style: GoogleFonts.oswald(
            letterSpacing: 1.5,
            fontSize: 22,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          /// **Theme Toggle Button**
          IconButton(
            icon: Icon(
              themeProvider.isDarkTheme ? Icons.dark_mode : Icons.light_mode,
              color: Colors.white,
            ),
            onPressed: themeProvider.toggleTheme,
          ),
          /// **More Options Menu**
          PopupMenuButton<String>(
            color: Colors.black,
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onSelected: (value) {
              if (value == 'Profile') {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProfileScreen()),
                );
              } else if (value == 'Logout') {
                _showLogoutDialog(context);
              }
            },
            itemBuilder: (BuildContext context) => [
              PopupMenuItem<String>(
                value: 'Profile',
                child: const Text('Profile',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              PopupMenuItem<String>(
                onTap: (){
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (BuildContext context) {
                    return SettingsPage();
                  }));
                },
                value: 'Settings',
                child: const Text('Settings',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              PopupMenuItem<String>(
                value: 'Logout',
                child: const Text('Logout',
                    style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ],
      ),

      /// **Drawer with Stylish UI**
      drawer: Drawer(
        backgroundColor: Colors.black,
        child: SingleChildScrollView(
          child: Column(
            children: [
              /// **Stylish Drawer Header**
              DrawerHeader(
                decoration: BoxDecoration(
                  color: Colors.red.shade900,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    /// **Profile Picture with a Border**
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: CircleAvatar(
                        radius: 45,
                        backgroundImage: user?.photoURL != null
                            ? NetworkImage(user!.photoURL!)
                            : const AssetImage('assets/images/default_avatar.png') as ImageProvider,
                      ),
                    ),
                    const SizedBox(height: 10),

                    /// **User Name (Handles Overflow)**
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          user?.displayName ?? 'Guest User',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    /// **User Email (Handles Overflow)**
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          user?.email ?? 'No Email',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),


              /// **Drawer Items**
              ListTile(
                leading: const Icon(Icons.person, color: Colors.white),
                title: const Text('Profile', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ProfileScreen()),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.settings, color: Colors.white),
                title: const Text('Settings', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (BuildContext context) {
                    return SettingsPage();
                  }));
                  // Implement settings navigation
                },
              ),

              /// **Extra Content to Enable Scrolling (Example)**
              ListTile(
                leading: const Icon(Icons.info, color: Colors.white),
                title: const Text('About', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (BuildContext context) {
                    return AboutPage();
                  }));
                  // About Page
                },
              ),

              /// **Logout at Bottom**
              const SizedBox(height: 20),
              Divider(color: Colors.white24, thickness: 1),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: const Text('Logout', style: TextStyle(color: Colors.red)),
                onTap: () => _showLogoutDialog(context),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),



      body: _pages[_currentIndex],

      /// **Bottom Navigation Bar with Modern Look**
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        backgroundColor: Colors.red.shade900,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white60,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, size: 28),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center, size: 28),
            label: 'Workout',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate, size: 28),
            label: 'BMI',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart, size: 28),
            label: 'Shop',
          ),
        ],
      ),
    );
  }
}


class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Black background for sleek look
      appBar: AppBar(
        title: Text("About Fit Good",
            style: GoogleFonts.oswald(
                fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.red.shade900, // Red Theme
        elevation: 5,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// **App Logo or Banner**
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.white,
                child: Image.asset("assets/images/img.png", height: 70),
              ),
            ),
            const SizedBox(height: 20),

            /// **App Introduction**
            Text(
              "Welcome to Fit Good, your ultimate fitness companion! Whether you are starting your journey or an experienced athlete, "
                  "our app provides the perfect tools to help you stay fit and healthy.",
              textAlign: TextAlign.center,
              style: GoogleFonts.lato(fontSize: 16, color: Colors.white70),
            ),
            const SizedBox(height: 25),

            /// **Key Features**
            _buildFeatureItem(Icons.fitness_center, "Personalized Workouts",
                "Choose from a variety of exercises that match your fitness level."),
            _buildFeatureItem(Icons.calculate, "BMI Calculator",
                "Monitor your body mass index and keep track of your health."),
            _buildFeatureItem(Icons.timeline, "Progress Tracking",
                "Track your workout history and see improvements over time."),
            _buildFeatureItem(Icons.shopping_cart, "Fitness Shop",
                "Get the best workout equipment and supplements."),
            _buildFeatureItem(Icons.account_circle, "Google Sign-In",
                "Easy login with your Google account."),
            _buildFeatureItem(Icons.dark_mode, "Dark & Light Mode",
                "Customize your experience for better comfort."),

            const SizedBox(height: 30),

            /// **Why Choose Fit Good**
            Text(
              "Why Choose Fit Good?",
              style: GoogleFonts.oswald(fontSize: 20, color: Colors.red.shade500),
            ),
            const SizedBox(height: 8),
            Text(
              "✔ Easy to Use – Simple and intuitive interface.\n"
                  "✔ Completely Free – No hidden fees, just fitness motivation.\n"
                  "✔ Designed for Everyone – Whether you want to lose weight, build muscle, or stay active.",
              style: GoogleFonts.lato(fontSize: 16, color: Colors.white70),
            ),
            const SizedBox(height: 30),

            /// **Motivational CTA**
            Center(
              child: Text(
                "Start Your Fitness Journey Today! 💪🔥",
                textAlign: TextAlign.center,
                style: GoogleFonts.oswald(
                    fontSize: 18,
                    color: Colors.red.shade500,
                    fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  /// **Feature Widget for Cleaner Code**
  Widget _buildFeatureItem(IconData icon, String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          Icon(icon, color: Colors.red.shade500, size: 30),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.oswald(fontSize: 18, color: Colors.white),
                ),
                const SizedBox(height: 5),
                Text(
                  description,
                  style: GoogleFonts.lato(fontSize: 14, color: Colors.white70),
                ),
              ],
            ),
          ),
          SizedBox(child: ElevatedButton(onPressed: (){}, child: Text("Button")))
        ],
      ),
    );
  }
}
