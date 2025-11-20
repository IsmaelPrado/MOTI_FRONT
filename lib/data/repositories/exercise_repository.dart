import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/exercise_model.dart';

class ExerciseRepository {
  final String _baseUrl = 'https://exercisedb.p.rapidapi.com/exercises';

  final Map<String, String> _headers = {
    'X-RapidAPI-Key': 'f653e2bb55msh3858c0c18057ad6p13b853jsn9340748249bf',
    'X-RapidAPI-Host': 'exercisedb.p.rapidapi.com',
  };

  Future<List<Exercise>> getExercises() async {
    final response = await http.get(Uri.parse(_baseUrl), headers: _headers);

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => Exercise.fromJson(e)).toList();
    } else {
      throw Exception('Error al obtener los ejercicios: ${response.statusCode}');
    }
  }

  Future<List<Exercise>> getByMuscle(String muscle) async {
    final url = '$_baseUrl/target/$muscle';
    final response = await http.get(Uri.parse(url), headers: _headers);

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => Exercise.fromJson(e)).toList();
    } else {
      throw Exception('Error al obtener ejercicios por músculo');
    }
  }
}
