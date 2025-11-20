import 'package:http/http.dart' as http;
import 'dart:convert';
import '../../core/constants.dart';
import 'token_service.dart';

class ApiService {
  Future<Map<String, String>> _getHeaders({bool withAuth = false}) async {
    final headers = {'Content-Type': 'application/json'};
    if (withAuth) {
      final token = await TokenService.getToken();
      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
      }
    }
    return headers;
  }

  Future<List<dynamic>> get(String endpoint, {bool auth = false}) async {
    final res = await http.get(
      Uri.parse('$apiBaseUrl/$endpoint'),
      headers: await _getHeaders(withAuth: auth),
    );
    if (res.statusCode == 200) return jsonDecode(res.body);
    throw Exception('Error al obtener datos: ${res.statusCode}');
  }

  Future<dynamic> post(String endpoint, Map<String, dynamic> data, {bool auth = false}) async {
    final res = await http.post(
      Uri.parse('$apiBaseUrl/$endpoint'),
      headers: await _getHeaders(withAuth: auth),
      body: jsonEncode(data),
    );

    if (res.statusCode == 200 || res.statusCode == 201) {
      return jsonDecode(res.body);
    } else {
      throw Exception('Error al enviar datos: ${res.statusCode}');
    }
  }

  Future<void> delete(String endpoint, {bool auth = false}) async {
    final res = await http.delete(
      Uri.parse('$apiBaseUrl/$endpoint'),
      headers: await _getHeaders(withAuth: auth),
    );

    if (res.statusCode != 204 && res.statusCode != 200) {
      throw Exception('Error al eliminar: ${res.statusCode}');
    }
  }
}
