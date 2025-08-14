class Habit {
  final int? id;
  final String name;
  final String description;
  final int streak;
  final DateTime lastCompleted;

  Habit({
    this.id,
    required this.name,
    required this.description,
    required this.streak,
    required this.lastCompleted,
  });

  // Example fromJson
  factory Habit.fromJson(Map<String, dynamic> json) {
    return Habit(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      streak: json['streak'],
      lastCompleted: DateTime.parse(json['lastCompleted']),
    );
  }

  // Example toJson
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'streak': streak,
      'lastCompleted': lastCompleted.toIso8601String(),
    };
  }
}
