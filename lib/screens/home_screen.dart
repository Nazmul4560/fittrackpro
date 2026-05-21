import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../widgets/activity_card.dart';
import '../widgets/workout_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // ================= HEADER =================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: const [
                    Text(
                      "Welcome back 👋",
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),

                    SizedBox(height: 6),

                    Text(
                      "Hello, Alex!",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const CircleAvatar(
                  radius: 28,

                  backgroundImage: NetworkImage(
                    "https://images.unsplash.com/photo-1494790108377-be9c29b29330",
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // ================= DATE =================
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),

              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),

                borderRadius: BorderRadius.circular(20),
              ),

              child: const Row(
                mainAxisSize: MainAxisSize.min,

                children: [
                  Icon(Icons.calendar_today, size: 16, color: Colors.white70),

                  SizedBox(width: 10),

                  Text(
                    "Monday, July 14 2025",
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // ================= MOTIVATION CARD =================
            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(24),

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF4D7CFE), Color(0xFF8B5CF6)],
                ),

                borderRadius: BorderRadius.circular(30),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: const [
                  Row(
                    children: [
                      Icon(Icons.flash_on, color: Colors.white),

                      SizedBox(width: 10),

                      Text(
                        "DAILY MOTIVATION",
                        style: TextStyle(
                          letterSpacing: 1,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20),

                  Text(
                    "\"Push yourself, because no one else is going to do it for you.\"",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "— Your inner champion",
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 35),

            // ================= DAILY ACTIVITY =================
            const Text(
              "Daily Activity",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(24),

              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),

                borderRadius: BorderRadius.circular(30),
              ),

              child: Column(
                children: [
                  // ===== Circular Progress =====
                  SizedBox(
                    height: 220,

                    child: Stack(
                      alignment: Alignment.center,

                      children: [
                        SizedBox(
                          height: 180,
                          width: 180,

                          child: CircularProgressIndicator(
                            value: 0.84,
                            strokeWidth: 14,
                            backgroundColor: Colors.white12,
                            color: Colors.cyan,
                          ),
                        ),

                        SizedBox(
                          height: 140,
                          width: 140,

                          child: CircularProgressIndicator(
                            value: 0.74,
                            strokeWidth: 14,
                            backgroundColor: Colors.transparent,
                            color: Colors.pinkAccent,
                          ),
                        ),

                        SizedBox(
                          height: 100,
                          width: 100,

                          child: CircularProgressIndicator(
                            value: 0.73,
                            strokeWidth: 14,
                            backgroundColor: Colors.transparent,
                            color: Colors.greenAccent,
                          ),
                        ),

                        const Column(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            Icon(
                              Icons.directions_run,
                              color: Colors.white,
                              size: 30,
                            ),

                            SizedBox(height: 10),

                            Text(
                              "ACTIVE",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,

                    children: const [
                      ActivityCard(
                        title: "Steps",
                        value: "8,432",
                        icon: Icons.directions_walk,
                        color: Colors.cyan,
                      ),

                      ActivityCard(
                        title: "Calories",
                        value: "1,847",
                        icon: Icons.local_fire_department,
                        color: Colors.pinkAccent,
                      ),

                      ActivityCard(
                        title: "Active",
                        value: "44m",
                        icon: Icons.timer,
                        color: Colors.greenAccent,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 35),

            // ================= WEEKLY PROGRESS =================
            const Text(
              "Workout Summary",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Container(
              height: 300,

              padding: const EdgeInsets.all(24),

              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),

                borderRadius: BorderRadius.circular(30),
              ),

              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(18),

                          decoration: BoxDecoration(
                            color: const Color(0xFF1E3A8A),

                            borderRadius: BorderRadius.circular(20),
                          ),

                          child: const Column(
                            children: [
                              Text(
                                "1h\n24m",
                                textAlign: TextAlign.center,

                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              SizedBox(height: 5),

                              Text("Today's Time"),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(width: 15),

                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(18),

                          decoration: BoxDecoration(
                            color: const Color(0xFF6D28D9),

                            borderRadius: BorderRadius.circular(20),
                          ),

                          child: const Column(
                            children: [
                              Text(
                                "5",
                                style: TextStyle(
                                  fontSize: 34,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              SizedBox(height: 5),

                              Text("Sessions"),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(width: 15),

                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(18),

                          decoration: BoxDecoration(
                            color: const Color(0xFF0F766E),

                            borderRadius: BorderRadius.circular(20),
                          ),

                          child: const Column(
                            children: [
                              Text(
                                "+12%",
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              SizedBox(height: 5),

                              Text("vs Last Week"),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  Expanded(
                    child: BarChart(
                      BarChartData(
                        borderData: FlBorderData(show: false),

                        gridData: FlGridData(show: false),

                        titlesData: FlTitlesData(show: false),

                        barGroups: [0, 1, 2, 3, 4, 5, 6]
                            .map(
                              (e) => BarChartGroupData(
                                x: e,

                                barRods: [
                                  BarChartRodData(
                                    toY: [3, 7, 5, 9, 8, 4, 6][e].toDouble(),

                                    width: 18,

                                    borderRadius: BorderRadius.circular(10),

                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFF4D7CFE),
                                        Color(0xFF8B5CF6),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 35),

            // ================= WORKOUT PROGRAMS =================
            const Text(
              "Workout Programs",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            const WorkoutTile(
              title: "Full Body Workout",
              duration: "45 mins",
              calories: "450",
              icon: Icons.fitness_center,
            ),

            const WorkoutTile(
              title: "Cardio Training",
              duration: "30 mins",
              calories: "320",
              icon: Icons.directions_run,
            ),

            const WorkoutTile(
              title: "Yoga Session",
              duration: "60 mins",
              calories: "210",
              icon: Icons.self_improvement,
            ),
          ],
        ),
      ),
    );
  }
}
