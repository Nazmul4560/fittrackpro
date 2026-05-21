import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../widgets/stat_card.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // ================= HEADER =================
            const Text(
              "Fitness Analytics",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            const Text(
              "Track your health progress",
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),

            const SizedBox(height: 30),

            // ================= MAIN STATS =================
            const StatCard(title: "Calories Burned", value: "12,540"),

            const StatCard(title: "Workout Sessions", value: "58"),

            const StatCard(title: "Weight Progress", value: "-4 KG"),

            const SizedBox(height: 20),

            // ================= BMI + HEART RATE =================
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(24),

                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.05),

                      borderRadius: BorderRadius.circular(24),
                    ),

                    child: const Column(
                      children: [
                        Icon(
                          Icons.monitor_weight,
                          color: Colors.cyan,
                          size: 40,
                        ),

                        SizedBox(height: 15),

                        Text("BMI", style: TextStyle(color: Colors.white70)),

                        SizedBox(height: 10),

                        Text(
                          "22.4",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 5),

                        Text(
                          "Normal",
                          style: TextStyle(color: Colors.greenAccent),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 20),

                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(24),

                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.05),

                      borderRadius: BorderRadius.circular(24),
                    ),

                    child: const Column(
                      children: [
                        Icon(
                          Icons.favorite,
                          color: Colors.pinkAccent,
                          size: 40,
                        ),

                        SizedBox(height: 15),

                        Text(
                          "Heart Rate",
                          style: TextStyle(color: Colors.white70),
                        ),

                        SizedBox(height: 10),

                        Text(
                          "142",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 5),

                        Text("BPM", style: TextStyle(color: Colors.pinkAccent)),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 35),

            // ================= WEEKLY GRAPH =================
            const Text(
              "Weekly Activity",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Container(
              height: 320,

              padding: const EdgeInsets.all(24),

              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),

                borderRadius: BorderRadius.circular(30),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const Text(
                    "Calories Burned",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Last 7 Days Performance",
                    style: TextStyle(color: Colors.white70),
                  ),

                  const SizedBox(height: 30),

                  Expanded(
                    child: LineChart(
                      LineChartData(
                        gridData: FlGridData(show: false),

                        borderData: FlBorderData(show: false),

                        titlesData: FlTitlesData(
                          leftTitles: const AxisTitles(),

                          rightTitles: const AxisTitles(),

                          topTitles: const AxisTitles(),

                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,

                              getTitlesWidget: (value, meta) {
                                const days = [
                                  'M',
                                  'T',
                                  'W',
                                  'T',
                                  'F',
                                  'S',
                                  'S',
                                ];

                                return Text(
                                  days[value.toInt()],
                                  style: const TextStyle(color: Colors.white70),
                                );
                              },
                            ),
                          ),
                        ),

                        lineBarsData: [
                          LineChartBarData(
                            spots: const [
                              FlSpot(0, 3),
                              FlSpot(1, 5),
                              FlSpot(2, 4),
                              FlSpot(3, 7),
                              FlSpot(4, 6),
                              FlSpot(5, 9),
                              FlSpot(6, 8),
                            ],

                            isCurved: true,

                            color: const Color(0xFF8B5CF6),

                            barWidth: 5,

                            belowBarData: BarAreaData(
                              show: true,

                              gradient: LinearGradient(
                                colors: [
                                  const Color(0xFF8B5CF6).withOpacity(0.4),

                                  Colors.transparent,
                                ],

                                begin: Alignment.topCenter,

                                end: Alignment.bottomCenter,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 35),

            // ================= HYDRATION =================
            const Text(
              "Hydration Tracker",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(24),

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF06B6D4), Color(0xFF3B82F6)],
                ),

                borderRadius: BorderRadius.circular(30),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const Row(
                    children: [
                      Icon(Icons.water_drop, color: Colors.white, size: 40),

                      SizedBox(width: 15),

                      Text(
                        "Water Intake",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),

                    child: LinearProgressIndicator(
                      value: 0.72,

                      minHeight: 18,

                      backgroundColor: Colors.white24,

                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    "2.1L / 3L Completed",
                    style: TextStyle(fontSize: 18),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
