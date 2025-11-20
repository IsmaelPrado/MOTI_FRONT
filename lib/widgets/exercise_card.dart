import 'package:flutter/material.dart';
import '../data/models/exercise_model.dart';

class ExerciseCard extends StatelessWidget {
  final Exercise exercise;

  const ExerciseCard({super.key, required this.exercise});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Image.network(
              exercise.gifUrl,
              height: 200,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  const Icon(Icons.fitness_center, size: 80),
            ),
            const SizedBox(height: 10),
            Text(
              exercise.name.toUpperCase(),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 5),
            Text("Músculo: ${exercise.target}"),
            Text("Parte del cuerpo: ${exercise.bodyPart}"),
            Text("Equipo: ${exercise.equipment}"),
          ],
        ),
      ),
    );
  }
}
