import 'package:flutter/material.dart';
import '../data/models/exercise_model.dart';
import '../data/repositories/exercise_repository.dart';
import '../widgets/exercise_card.dart';

class ExercisePage extends StatefulWidget {
  const ExercisePage({super.key});

  @override
  State<ExercisePage> createState() => _ExercisePageState();
}

class _ExercisePageState extends State<ExercisePage> {
  final ExerciseRepository _repo = ExerciseRepository();
  List<Exercise> exercises = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadExercises();
  }

  Future<void> _loadExercises() async {
    try {
      final data = await _repo.getExercises();
      setState(() {
        exercises = data.take(20).toList(); // Solo mostramos 20 para ejemplo
        loading = false;
      });
    } catch (e) {
      setState(() => loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("🏋️ Ejercicios Recomendados")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: exercises.length,
              itemBuilder: (context, i) {
                final ex = exercises[i];
                return ExerciseCard(exercise: ex);
              },
            ),
    );
  }
}
