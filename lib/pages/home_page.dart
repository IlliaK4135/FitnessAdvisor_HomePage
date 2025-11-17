import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'profile_edit_page.dart';
import 'exercises_page.dart';

class Exercise {
  final String name;
  final int count;

  Exercise({required this.name, required this.count});
}

class HomePage extends StatefulWidget {
  final VoidCallback onNavigateToExercises;
  final VoidCallback onNavigateToProfile;

  const HomePage({
    super.key,
    required this.onNavigateToExercises,
    required this.onNavigateToProfile,
  });

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Mock user data
  String name = "Illia Krachun";
  String username = "illiakrach";
  String email = "user@example.com";
  String password = "password123";
  double weight = 70;
  double height = 175;
  String? profileImagePath;

  int _selectedIndex = 1; // Home selected by default

  List<Exercise> todayExercises = [
    Exercise(name: "Push-ups", count: 20),
    Exercise(name: "Sit-ups", count: 30),
    Exercise(name: "Squats", count: 25),
  ];

  List<double> lastWeekExercises = [20, 25, 18, 22, 30, 15, 28];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          // Full screen gradient
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.white, Color(0xFFA6ADFD)],
              ),
            ),
          ),
          Column(
            children: [
              // Scrollable content
              Expanded(
                child: SafeArea(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Welcome message
                        Text(
                          "Hello, $name!",
                          style: const TextStyle(
                              fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 20),

                        // Exercises Box
                        Card(
                          margin: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          elevation: 3,
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Today's Exercises",
                                  style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 10),
                                for (var ex in todayExercises)
                                  ListTile(
                                    leading: const Icon(Icons.fitness_center),
                                    title: Text(ex.name),
                                    trailing: Text("${ex.count} reps"),
                                  ),
                                const SizedBox(height: 10),
                                Center(
                                  child: ElevatedButton(
                                    onPressed: widget.onNavigateToExercises,
                                    child: const Text("See All Exercises"),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        // Chart for last week
                        const Text(
                          "Last Week Activity",
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          height: 200,
                          padding: const EdgeInsets.all(8),
                          child: BarChart(
                            BarChartData(
                              alignment: BarChartAlignment.spaceAround,
                              maxY: 40,
                              barTouchData: BarTouchData(enabled: true),
                              titlesData: FlTitlesData(
                                leftTitles: AxisTitles(
                                  sideTitles: SideTitles(showTitles: true),
                                ),
                                bottomTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    getTitlesWidget: (value, meta) {
                                      const days = [
                                        "Mon",
                                        "Tue",
                                        "Wed",
                                        "Thu",
                                        "Fri",
                                        "Sat",
                                        "Sun"
                                      ];
                                      return Text(days[value.toInt() % 7]);
                                    },
                                  ),
                                ),
                              ),
                              borderData: FlBorderData(show: false),
                              barGroups: [
                                for (int i = 0; i < lastWeekExercises.length; i++)
                                  BarChartGroupData(
                                    x: i,
                                    barRods: [
                                      BarChartRodData(
                                        toY: lastWeekExercises[i],
                                        color: const Color(0xFFA6ADFD),
                                        width: 18,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 80), // space above bottom nav
                      ],
                    ),
                  ),
                ),
              ),

              // Grouped bottom navigation
              Container(
                margin: const EdgeInsets.all(16),
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _bottomNavItem(Icons.chat, 0),
                    _bottomNavItem(Icons.home, 1),
                    _bottomNavItem(Icons.person, 2),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _bottomNavItem(IconData icon, int index) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        // Only update selection for Home tab
        if (index == 1) {
          setState(() {
            _selectedIndex = index;
          });
          return;
        }

        switch (index) {
          case 0:
            Navigator.pushNamed(context, '/chat');
            break;
          case 2:
            widget.onNavigateToProfile();
            break;
        }
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFA6ADFD) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: isSelected ? Colors.white : Colors.black54, size: 28),
      ),
    );
  }
}
