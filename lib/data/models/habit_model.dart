class Habit {
  final int? id;
  final String name;
  final String? description;
  final bool completed;
  final String frequency;     // daily / weekly / custom
  final int streak;           // días seguidos cumplidos
  final String? lastCompleted; // fecha del último cumplimiento (ISO string)
  final int? userId;          // id del usuario dueño del hábito

  Habit({
    this.id,
    required this.name,
    this.description,
    this.completed = false,
    this.frequency = "diario",
    this.streak = 0,
    this.lastCompleted,
    this.userId,
  });

  factory Habit.fromJson(Map<String, dynamic> json) => Habit(
        id: json['id'],
        name: json['name'],
        description: json['description'],
        completed: json['completed'] ?? false,
        frequency: json['frequency'] ?? 'daily',
        streak: json['streak'] ?? 0,
        lastCompleted: json['last_completed'],
        userId: json['user_id'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'completed': completed,
        'frequency': frequency,
        'streak': streak,
        'last_completed': lastCompleted,
        'user_id': userId,
      };
}
