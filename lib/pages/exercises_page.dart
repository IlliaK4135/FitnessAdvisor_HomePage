import 'package:flutter/material.dart';
import 'home_page.dart'; // For Exercise class

class ExercisesPage extends StatelessWidget {
  final List<Exercise> exercises;

  ExercisesPage({required this.exercises});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("All Exercises"),
        backgroundColor: Color(0xFFA6ADFD),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Color(0xFFA6ADFD)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView.builder(
          padding: EdgeInsets.all(16),
          itemCount: exercises.length,
          itemBuilder: (context, index) {
            final ex = exercises[index];
            return Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              elevation: 3,
              margin: EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                leading: Icon(Icons.fitness_center),
                title: Text(ex.name, style: TextStyle(fontWeight: FontWeight.bold)),
                trailing: Text("${ex.count} reps"),
              ),
            );
          },
        ),
      ),
    );
  }
}
