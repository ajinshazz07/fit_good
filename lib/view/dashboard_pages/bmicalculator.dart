import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class BMICalculatorScreen extends StatefulWidget {
  @override
  _BMICalculatorScreenState createState() => _BMICalculatorScreenState();
}

class _BMICalculatorScreenState extends State<BMICalculatorScreen> {
  final TextEditingController weightController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  final TextEditingController ageController = TextEditingController();

  String result = '';
  String category = '';
  String weightSuggestion = '';
  Color categoryColor = Colors.white;

  void calculateBMI() {
    double weight = double.tryParse(weightController.text) ?? 0;
    double height = double.tryParse(heightController.text) ?? 0;
    int age = int.tryParse(ageController.text) ?? 0;

    if (weight > 0 && height > 0 && age > 0) {
      double bmi = weight / ((height / 100) * (height / 100));

      // Calculate ideal weight range
      double minWeight = 18.5 * ((height / 100) * (height / 100));
      double maxWeight = 24.9 * ((height / 100) * (height / 100));

      // Determine category and color
      if (bmi < 18.5) {
        category = 'Underweight';
        categoryColor = Colors.blueAccent;
        weightSuggestion = 'You need to gain at least ${(minWeight - weight).toStringAsFixed(1)} kg.';
      } else if (bmi >= 18.5 && bmi < 24.9) {
        category = 'Normal Weight';
        categoryColor = Colors.green;
        weightSuggestion = 'Your weight is in the normal range!';
      } else if (bmi >= 25 && bmi < 29.9) {
        category = 'Overweight';
        categoryColor = Colors.orangeAccent;
        weightSuggestion = 'You need to lose at least ${(weight - maxWeight).toStringAsFixed(1)} kg.';
      } else {
        category = 'Obese';
        categoryColor = Colors.redAccent;
        weightSuggestion = 'You need to lose at least ${(weight - maxWeight).toStringAsFixed(1)} kg.';
      }

      setState(() {
        result = 'Your BMI: ${bmi.toStringAsFixed(2)}';
      });
    } else {
      setState(() {
        result = 'Please enter valid values';
        category = '';
        categoryColor = Colors.white;
        weightSuggestion = '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        leading: Icon(Icons.calculate_outlined),
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'BMI Calculator',
          style: GoogleFonts.montserrat(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          // 🌟 Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.black, Colors.redAccent],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // 📱 Main Content
          SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 💪 Top Icon
                const Icon(
                  FontAwesomeIcons.dumbbell,
                  size: 80,
                  color: Colors.redAccent,
                ),
                const SizedBox(height: 20),

                // 🔢 Input Fields
                _buildTextField(weightController, 'Weight (kg)', FontAwesomeIcons.weightScale),
                const SizedBox(height: 15),
                _buildTextField(heightController, 'Height (cm)', FontAwesomeIcons.rulerVertical),
                const SizedBox(height: 15),
                _buildTextField(ageController, 'Age (years)', FontAwesomeIcons.calendarAlt),
                const SizedBox(height: 25),

                // 🎯 Calculate Button with Animation
                AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeInOut,
                  child: ElevatedButton.icon(
                    onPressed: calculateBMI,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    icon: const Icon(FontAwesomeIcons.calculator, color: Colors.white),
                    label: Text(
                      'Calculate BMI',
                      style: GoogleFonts.montserrat(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // 📊 Result Card with Glassmorphism Effect
                if (result.isNotEmpty)
                  _buildResultCard(
                    FontAwesomeIcons.heartbeat,
                    result,
                    category.isNotEmpty ? 'Category: $category' : '',
                    categoryColor,
                  ),

                if (weightSuggestion.isNotEmpty)
                  _buildResultCard(
                    FontAwesomeIcons.weight,
                    'Weight Advice',
                    weightSuggestion,
                    Colors.yellowAccent,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🎨 Custom Input Field
  Widget _buildTextField(TextEditingController controller, String label, IconData icon) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
        labelText: label,
        labelStyle: GoogleFonts.montserrat(color: Colors.white),
        prefixIcon: Icon(icon, color: Colors.white),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  // 📊 Glassmorphism Result Card
  Widget _buildResultCard(IconData icon, String title, String subtitle, Color textColor) {
    return Container(
      width: double.infinity, // Ensures the container fits the screen width
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 40, color: Colors.redAccent),
          const SizedBox(width: 15),
          Expanded( // Prevents overflow
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.montserrat(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                if (subtitle.isNotEmpty) ...[
                  const SizedBox(height: 5),
                  Text(
                    subtitle,
                    style: GoogleFonts.montserrat(
                      fontSize: 16, // Reduced font size for better fit
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                    softWrap: true,
                    overflow: TextOverflow.ellipsis, // Trims extra text safely
                    maxLines: 2, // Limits to 2 lines, avoiding overflow
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

}
