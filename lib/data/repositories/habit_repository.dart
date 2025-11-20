import '../models/habit_model.dart';
import '../services/api_service.dart';

class HabitRepository {
  final ApiService _api = ApiService();

  Future<List<Habit>> getHabits() async {
    final data = await _api.get("habits/", auth: true);
    return data.map<Habit>((h) => Habit.fromJson(h)).toList();
  }

  Future<Habit> createHabit(Habit habit) async {
    final data = await _api.post("habits/", habit.toJson(), auth: true);
    return Habit.fromJson(data);
  }

  Future<void> deleteHabit(int id) async {
    await _api.delete("habits/$id", auth: true);
  }
}
