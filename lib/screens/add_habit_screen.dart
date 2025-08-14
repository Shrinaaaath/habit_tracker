import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:habit_tracker/model/habit.dart';
import 'package:habit_tracker/services/api_service.dart';
import 'package:habit_tracker/services/db_service.dart';

class AddHabitScreen extends StatefulWidget {
  const AddHabitScreen({Key? key}) : super(key: key);

  @override
  State<AddHabitScreen> createState() => _AddHabitScreenState();
}

class _AddHabitScreenState extends State<AddHabitScreen> {
  final _formKey = GlobalKey<FormState>();
  String name = "";
  String description = "";
  final ApiService apiService = ApiService();
  final DBService dbService = DBService();

  Future<void> _saveHabit() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final habit = Habit(
        name: name,
        description: description,
        streak: 0,
        lastCompleted: DateTime.now(),
      );

      await apiService.addHabit(habit);
      await dbService.insertHabit(habit);

      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Habit", style: GoogleFonts.poppins()),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: "Habit Name"),
                validator: (value) =>
                    value!.isEmpty ? "Please enter a name" : null,
                onSaved: (value) => name = value!,
              ),
              const SizedBox(height: 12),
              TextFormField(
                decoration: const InputDecoration(labelText: "Description"),
                onSaved: (value) => description = value!,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                    try {
                    await _saveHabit();
                    } catch (e) {
                    print("Unexpected error: $e");
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Something went wrong")),
                    );
                    }
                },
                child: const Text("Save"),
                )
            ],
          ),
        ),
      ),
    );
  }
}
