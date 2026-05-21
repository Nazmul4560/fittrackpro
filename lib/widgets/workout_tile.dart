import 'package:flutter/material.dart';

class WorkoutTile extends StatelessWidget {
  final String title;
  final String duration;
  final String calories;
  final IconData icon;

  const WorkoutTile({
    super.key,
    required this.title,
    required this.duration,
    required this.calories,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
      ),

      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFF8B5CF6),

            child: Icon(icon, color: Colors.white),
          ),

          const SizedBox(width: 20),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 5),

                Text("$duration • $calories kcal"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
