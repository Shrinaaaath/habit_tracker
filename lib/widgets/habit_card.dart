import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:habit_tracker/model/habit.dart';

class HabitCard extends StatelessWidget {
  final Habit habit;
  final VoidCallback onMarkDone;

  const HabitCard({
    Key? key,
    required this.habit,
    required this.onMarkDone,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        title: Text(
          habit.name,
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          "${habit.description}\nStreak: ${habit.streak} days",
          style: GoogleFonts.poppins(fontSize: 13),
        ),
        trailing: ElevatedButton(
          onPressed: onMarkDone,
          child: const Text("Done"),
        ),
      ),
    );
  }
}
