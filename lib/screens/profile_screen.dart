import 'package:flutter/material.dart';

import '../widgets/profile_tile.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const SizedBox(height: 20),

            const CircleAvatar(
              radius: 60,

              backgroundImage: NetworkImage(
                "https://images.unsplash.com/photo-1494790108377-be9c29b29330",
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Alex Johnson",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            const Text(
              "Fitness Enthusiast",
              style: TextStyle(color: Colors.white70),
            ),

            const SizedBox(height: 40),

            const ProfileTile(
              icon: Icons.height,
              title: "Height",
              value: "178 cm",
            ),

            const ProfileTile(
              icon: Icons.monitor_weight,
              title: "Weight",
              value: "72 KG",
            ),

            const ProfileTile(
              icon: Icons.flag,
              title: "Goal",
              value: "Build Muscle",
            ),

            const ProfileTile(
              icon: Icons.local_fire_department,
              title: "Calories Goal",
              value: "2500",
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8B5CF6),
                ),

                onPressed: () {},

                child: const Text("Edit Profile"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
