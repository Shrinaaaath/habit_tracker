import 'package:habit_tracker/widgets/habit_card.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:habit_tracker/model/habit.dart';
import 'package:habit_tracker/services/api_service.dart';
import 'package:habit_tracker/services/db_service.dart';
import 'add_habit_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService apiService = ApiService();
  final DBService dbService = DBService();
  List<Habit> habits = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadHabits();
  }

  Future<void> _loadHabits() async {
    try {
      // Try API first
      final apiHabits = await apiService.fetchHabits();
      setState(() {
        habits = apiHabits;
        isLoading = false;
      });

      // Save to local DB for offline
      for (var habit in apiHabits) {
        await dbService.insertHabit(habit);
      }
    } catch (_) {
      // If API fails, load from SQLite
      final localHabits = await dbService.getHabits();
      setState(() {
        habits = localHabits;
        isLoading = false;
      });
    }
  }

  void _goToAddHabit() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddHabitScreen()),
    );
    if (result == true) {
      _loadHabits();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          "My Habits",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : habits.isEmpty
              ? Center(
                  child: Text(
                    "No habits yet. Tap + to add one!",
                    style: GoogleFonts.poppins(
                      color: Colors.grey[600],
                      fontSize: 16,
                    ),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: habits.length,
                  itemBuilder: (context, index) {
                    return HabitCard(
                      habit: habits[index],
                      onMarkDone: () async {
                        final updatedHabit = Habit(
                          id: habits[index].id,
                          name: habits[index].name,
                          description: habits[index].description,
                          streak: habits[index].streak + 1,
                          lastCompleted: DateTime.now(),
                        );
                        await apiService.updateHabit(updatedHabit);
                        await dbService.insertHabit(updatedHabit);
                        _loadHabits();
                      },
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: _goToAddHabit,
        child: const Icon(Icons.add),
      ),
    );
  }
}
