import 'package:carousel_slider/carousel_slider.dart';
import 'package:fit_good/home_buttons/stopwatch_screen.dart';
import 'package:fit_good/home_buttons/workout_planning_screen.dart';
import 'package:fit_good/view/diet_planninig_screen.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int activeIndex = 0;

  String getGreeting() {
    int hour = DateTime.now().hour;
    if (hour < 12) {
      return "Good Morning!";
    } else if (hour < 17) {
      return "Good Afternoon!";
    } else {
      return "Good Evening!";
    }
  }

  final List<Map<String, String>> carouselItems = [
    {
      "image": 'assets/images/poster3.jpeg',
      "url": "https://www.verywellfit.com/",
    },
    {
      "image": 'assets/images/poster4.jpeg',
      "url": "https://barbend.com/",
    },
    {
      "image": 'assets/images/poster1.jpeg',
      "url": "https://breakingmuscle.com/",
    },
    {
      "image": 'assets/images/poster2.jpeg',
      "url": "https://www.t-nation.com/",
    },
  ];

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not launch $url')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple.shade900, Colors.red.shade900],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 50),
              Text(
                getGreeting(),
                style: GoogleFonts.oswald(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                "Your Fitness Hub",
                style: GoogleFonts.lato(
                  fontSize: 18,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 15),

              /// Carousel
              CarouselSlider.builder(
                options: CarouselOptions(
                  height: 220,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  viewportFraction: 0.8,
                  onPageChanged: (index, reason) {
                    setState(() => activeIndex = index);
                  },
                ),
                itemCount: carouselItems.length,
                itemBuilder: (context, index, realIndex) {
                  final item = carouselItems[index];
                  final image = item["image"] ?? '';
                  final url = item["url"] ?? '';
                  return GestureDetector(
                    onTap: () => _launchURL(url),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.redAccent.withOpacity(0.5),
                            blurRadius: 15,
                            spreadRadius: 4,
                          )
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset(
                          image,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 10),

              /// Indicator
              AnimatedSmoothIndicator(
                activeIndex: activeIndex,
                count: carouselItems.length,
                effect: ExpandingDotsEffect(
                  activeDotColor: Colors.red.shade900,
                  dotHeight: 8,
                  dotWidth: 8,
                  spacing: 6,
                ),
              ),
              const SizedBox(height: 30),

              /// Buttons
              Wrap(
                spacing: 20,
                runSpacing: 20,
                alignment: WrapAlignment.center,
                children: [
                  _buildActionButton(Icons.fitness_center, "Workout Plans", () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => WorkoutPlanningPage()),
                    );
                  }),
                  _buildActionButton(Icons.restaurant, "Diet Plans", () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => DietPlanningPage()),
                    );
                  }),
                  _buildActionButton(Icons.local_drink, "Hydration Tracker", () {
                    _showHydrationDialog();
                  }),
                  _buildActionButton(Icons.directions_walk, "Step Counter", () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => StopwatchScreen()),
                    );
                  }),
                ],
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  /// Action Button Builder
  Widget _buildActionButton(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          AnimatedContainer(
            duration: Duration(milliseconds: 300),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.white.withOpacity(0.3),
                  blurRadius: 5,
                  spreadRadius: 1,
                )
              ],
            ),
            child: Icon(icon, size: 40, color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: GoogleFonts.lato(fontSize: 14, color: Colors.white),
          ),
        ],
      ),
    );
  }

  /// Hydration Dialog
  void _showHydrationDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.black,
          title: Text("Hydration Tracker", style: TextStyle(color: Colors.white)),
          content: Text(
            "Track your daily water intake here.",
            style: TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text("Close", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}
