import 'package:flutter/material.dart';

class WorkoutDetailScreen extends StatelessWidget {
  final String category;
  final List<String> exercises;

  WorkoutDetailScreen({required this.category, required this.exercises});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('$category Workout')),
      body: ListView.builder(
        itemCount: exercises.length,
        itemBuilder: (context, index) {
          return Card(
            color: Colors.black,
            margin: EdgeInsets.all(10),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: ListTile(
              title: Text(
                exercises[index],
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
              trailing: Icon(Icons.check_circle_outline, color: Colors.white70),
            ),
          );
        },
      ),
    );
  }
}
