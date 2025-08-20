import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class DietPlanningPage extends StatelessWidget {
  final List<Map<String, String>> dietPlans = [
    {
      "name": "Weight Loss",
      "icon": "🔥",
      "description": "Low-calorie meals for fat burning.",
      "url": "https://en.wikipedia.org/wiki/Weight_loss",
      "advice": "To lose weight effectively, focus on a balanced diet with a calorie deficit. Include lean proteins, fiber-rich vegetables, and whole grains while avoiding processed foods and sugary beverages."
    },
    {
      "name": "Muscle Gain",
      "icon": "💪",
      "description": "High-protein meals for muscle building.",
      "url": "https://en.wikipedia.org/wiki/Strength_training",
      "advice": "Building muscle requires a combination of strength training and protein-rich meals. Prioritize lean meats, eggs, and legumes, and ensure you get enough calories to support muscle recovery."
    },
    {
      "name": "Keto Diet",
      "icon": "🥑",
      "description": "Low-carb, high-fat meals for ketosis.",
      "url": "https://en.wikipedia.org/wiki/Ketogenic_diet",
      "advice": "The ketogenic diet focuses on reducing carbs and increasing healthy fats to shift the body into ketosis. Stay hydrated and include leafy greens, nuts, and healthy oils in your meals."
    },
    {
      "name": "Vegan Diet",
      "icon": "🥦",
      "description": "Plant-based meals for a healthier lifestyle.",
      "url": "https://en.wikipedia.org/wiki/Veganism",
      "advice": "A vegan diet can be rich in nutrients if well-planned. Incorporate legumes, whole grains, and a variety of fruits and vegetables to ensure adequate protein, vitamins, and minerals."
    },
    {
      "name": "Intermittent Fasting",
      "icon": "⏳",
      "description": "Timed eating for better metabolism.",
      "url": "https://en.wikipedia.org/wiki/Intermittent_fasting",
      "advice": "Intermittent fasting helps regulate insulin levels and improve metabolism. Stay hydrated and ensure you eat balanced meals during your eating window to get essential nutrients."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Diet Plans", style: GoogleFonts.lato(fontSize: 20, color: Colors.white)),
        backgroundColor: Colors.green.shade700,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [Colors.green.shade900, Colors.black], begin: Alignment.topCenter, end: Alignment.bottomCenter),
        ),
        child: ListView.builder(
          itemCount: dietPlans.length,
          itemBuilder: (context, index) {
            var plan = dietPlans[index];
            return Card(
              color: Colors.black,
              margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              elevation: 4,
              child: ListTile(
                leading: Text(plan["icon"]!, style: TextStyle(fontSize: 30)),
                title: Text(plan["name"]!, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                subtitle: Text(plan["description"]!, style: TextStyle(fontSize: 14, color: Colors.white70)),
                trailing: Icon(Icons.arrow_forward_ios, color: Colors.greenAccent),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DietDetailPage(
                      name: plan["name"]!,
                      advice: plan["advice"]!,
                      url: plan["url"]!,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class DietDetailPage extends StatelessWidget {
  final String name;
  final String advice;
  final String url;

  DietDetailPage({required this.name, required this.advice, required this.url});

  Future<void> _launchURL(String url, BuildContext context) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Could not open link: $url')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name, style: GoogleFonts.lato(fontSize: 20, color: Colors.white)),
        backgroundColor: Colors.green.shade700,
      ),
      body: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [Colors.green.shade900, Colors.black], begin: Alignment.topCenter, end: Alignment.bottomCenter),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Advice for $name",
              style: GoogleFonts.oswald(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            SizedBox(height: 10),
            Text(
              advice,
              style: GoogleFonts.lato(fontSize: 16, color: Colors.white70),
            ),
            SizedBox(height: 20),
            Center(
              child: ElevatedButton.icon(
                onPressed: () => _launchURL(url, context),
                icon: Icon(Icons.open_in_browser, color: Colors.white),
                label: Text("Learn More on Wikipedia", style: GoogleFonts.lato(fontSize: 16)),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green.shade600, padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}