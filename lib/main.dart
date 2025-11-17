import 'package:fitnessadvisor_app/pages/home_page.dart';
import 'package:fitnessadvisor_app/pages/profile_edit_page.dart';
import 'package:fitnessadvisor_app/pages/exercises_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fitness App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: Builder(
        builder: (context) {
          return HomePage(
            // Navigate to exercises page
            onNavigateToExercises: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ExercisesPage(
                    exercises: [
                      Exercise(name: "Push-ups", count: 20),
                      Exercise(name: "Sit-ups", count: 30),
                      Exercise(name: "Squats", count: 25),
                    ],
                  ),
                ),
              );
            },
            // Navigate to profile page
            onNavigateToProfile: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProfileEditPage(
                    name: "Illia Krachun",
                    username: "illiakrach",
                    email: "user@example.com",
                    password: "password123",
                    weight: 70,
                    height: 175,
                    profileImagePath: null,
                    onProfileUpdated: ({
                      required String username,
                      required double weight,
                      required double height,
                      required String? profileImagePath,
                    }) {
                      // Optional: handle updated profile data here
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
      routes: {
        '/chat': (context) => Scaffold(
              appBar: AppBar(title: Text("AI Chat")),
              body: Center(child: Text("Chat page placeholder")),
            ),
      },
    );
  }
}
