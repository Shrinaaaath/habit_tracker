import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:habit_tracker/model/habit.dart';

class ApiService {
  static const String baseUrl = "http://127.0.0.1:8000/api"; // Change for deployment

  Future<List<Habit>> fetchHabits() async {
    final response = await http.get(Uri.parse('$baseUrl/habits/'));
    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((habit) => Habit.fromJson(habit)).toList();
    } else {
      throw Exception('Failed to load habits');
    }
  }

  Future<void> addHabit(Habit habit) async {
    await http.post(
      Uri.parse('$baseUrl/habits/'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(habit.toJson()),
    );
  }

  Future<void> updateHabit(Habit habit) async {
    await http.put(
      Uri.parse('$baseUrl/habits/${habit.id}/'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(habit.toJson()),
    );
  }

  Future<void> deleteHabit(int id) async {
    await http.delete(Uri.parse('$baseUrl/habits/$id/'));
  }
}
