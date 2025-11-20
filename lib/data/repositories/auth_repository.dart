import 'package:moti/data/services/api_service.dart';
import 'package:moti/data/services/token_service.dart';

import '../models/user_model.dart';

class AuthRepository {
  final ApiService _api = ApiService();

    Future<void> login(String email, String password) async {
    final response = await _api.post('auth/login', {
      'email': email,
      'password': password,
    });

    final token = response['access_token'];
    if (token == null) throw Exception('No se recibió el token');

    // Guardar token localmente
    await TokenService.saveToken(token);
  }

  Future<UserModel> register(String name, String email, String password) async {
    final response = await _api.post('auth/register', {
      'name': name,
      'email': email,
      'password': password,
    });
    return UserModel.fromJson(response);
  }
}
