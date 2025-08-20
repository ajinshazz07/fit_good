import 'package:fit_good/providers/workout_provider.dart';
import 'package:fit_good/view/dashboard_pages/workoutscreen.dart';
import 'package:fit_good/home_buttons/workout_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class WorkoutPlanningPage extends StatelessWidget {
  final List<Map<String, dynamic>> categories = [
    {"name": "Strength", "icon": "🏋️", "benefit": "Builds muscle & strength.", "exercises": ["Bench Press", "Deadlift", "Squats"]},
    {"name": "Cardio", "icon": "🏃", "benefit": "Improves endurance.", "exercises": ["Running", "Cycling", "Jump Rope"]},
    {"name": "Yoga", "icon": "🧘", "benefit": "Enhances flexibility.", "exercises": ["Sun Salutation", "Downward Dog", "Child's Pose"]},
    {"name": "HIIT", "icon": "🔥", "benefit": "Burns fat quickly.", "exercises": ["Jump Squats", "Burpees", "Mountain Climbers"]},
    {"name": "Stretching", "icon": "🤸", "benefit": "Improves mobility.", "exercises": ["Hamstring Stretch", "Shoulder Stretch", "Quadriceps Stretch"]},
  ];

  @override
  Widget build(BuildContext context) {
    final workoutProvider = Provider.of<WorkoutProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Workout Planner")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              "Plan Your Workouts for Better Health",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.redAccent),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: categories.length,
              itemBuilder: (context, index) {
                var category = categories[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => WorkoutDetailScreen(
                          category: category["name"]!,
                          exercises: category["exercises"]!,
                        ),
                      ),
                    );
                  },
                  child: Card(
                    color: Colors.black,
                    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    elevation: 4,
                    child: ListTile(
                      leading: Text(category["icon"]!, style: TextStyle(fontSize: 24)),
                      title: Text(category["name"]!, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                      subtitle: Text(category["benefit"]!, style: TextStyle(fontSize: 14, color: Colors.white70)),
                      trailing: Icon(
                        workoutProvider.selectedWorkouts.contains(category["name"]!)
                            ? Icons.check_circle
                            : Icons.fitness_center,
                        color: workoutProvider.selectedWorkouts.contains(category["name"]!)
                            ? Colors.green
                            : Colors.redAccent,
                      ),
                      onTap: () => workoutProvider.toggleWorkout(category["name"]!),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 14, horizontal: 32),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                backgroundColor: Colors.redAccent,
              ),
              onPressed: () {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (BuildContext context) {
                  return WorkoutScreen();
                }));
              },
              child: Text("Start Workout", style: TextStyle(fontSize: 18, color: Colors.white)),
            ),
          )
        ],
      ),
    );
  }
}
