import 'package:fit_good/view/dashboard_pages/homepage.dart';
import 'package:fit_good/view/homescreen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../fadeinup.dart';
import '../workout_pages/burpees.dart';
import '../workout_pages/lunges.dart';
import '../workout_pages/squat.dart';
import '../workout_pages/plank.dart';
import '../workout_pages/bicycle_crunches.dart';
import '../workout_pages/crunches.dart';
import '../workout_pages/pushup.dart';

class WorkoutScreen extends StatefulWidget {
  @override
  _WorkoutScreenState createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends State<WorkoutScreen> {
  final List<String> workouts = [
    'Push-ups',
    'Squats',
    'Lunges',
    'Plank',
    'Burpees',
    'Crunches',
    'Bicycle Crunches',
  ];

  final Set<int> completedWorkouts = {};

  final Map<String, Widget Function()> workoutScreens = {
    'Push-ups': () => PushupScreen(),
    'Squats': () => SquatsScreen(),
    'Lunges': () => LungesScreen(),
    'Plank': () => PlankScreen(),
    'Burpees': () => BurpeesScreen(),
    'Crunches': () => CrunchesScreen(),
    'Bicycle Crunches': () => BicycleCrunchesScreen(),
  };

  void toggleWorkoutCompletion(int index) {
    setState(() {
      if (completedWorkouts.contains(index)) {
        completedWorkouts.remove(index);
      } else {
        completedWorkouts.add(index);
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          completedWorkouts.contains(index)
              ? '${workouts[index]} marked as completed! ✅'
              : '${workouts[index]} marked as incomplete! ❌',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: completedWorkouts.contains(index) ? Colors.green : Colors.red,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void openWorkoutScreen(int index) {
    final workoutName = workouts[index];
    if (workoutScreens.containsKey(workoutName)) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => workoutScreens[workoutName]!()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (BuildContext context) {
            return HomeScreen();
          }));
        }, icon: Icon(Icons.arrow_back_outlined)),
        title: Text(
          'Workout Tracker',
          style: GoogleFonts.montserrat(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        backgroundColor: Colors.red.shade900,
        centerTitle: true,
        elevation: 5,
      ),
      body: Stack(
        children: [
          // Background Decoration
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.black, Colors.redAccent],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // Main Content
          ListView.builder(
            itemCount: workouts.length,
            itemBuilder: (context, index) {
              return WorkoutTile(
                workoutName: workouts[index],
                isCompleted: completedWorkouts.contains(index),
                index: index,
                onToggleCompletion: toggleWorkoutCompletion,
                onTap: openWorkoutScreen,
              );
            },
          ),
        ],
      ),
    );
  }
}

// 🔹 New Reusable `WorkoutTile` Widget
class WorkoutTile extends StatelessWidget {
  final String workoutName;
  final bool isCompleted;
  final int index;
  final Function(int) onToggleCompletion;
  final Function(int) onTap;

  const WorkoutTile({
    Key? key,
    required this.workoutName,
    required this.isCompleted,
    required this.index,
    required this.onToggleCompletion,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FadeInUp(
      duration: Duration(milliseconds: 300 + (index * 100)), // Staggered animation
      child: Card(
        elevation: 6,
        margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        color: Colors.white.withOpacity(0.15), // More opacity for better visibility
        child: InkWell(
          borderRadius: BorderRadius.circular(15), // Smooth tap effect
          onTap: () => onTap(index), // Navigate to workout details
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            title: Text(
              workoutName,
              style: GoogleFonts.montserrat(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                decoration: isCompleted ? TextDecoration.lineThrough : TextDecoration.none,
                color: isCompleted ? Colors.grey.shade400 : Colors.white,
              ),
            ),
            trailing: GestureDetector(
              onTap: () => onToggleCompletion(index),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, animation) => ScaleTransition(scale: animation, child: child),
                child: Icon(
                  isCompleted ? Icons.check_circle : Icons.cancel,
                  key: ValueKey<bool>(isCompleted),
                  color: isCompleted ? Colors.greenAccent : Colors.redAccent,
                  size: 30,
                ),
              ),
            ),
          ),
        ),
      ),
    );

  }
}
