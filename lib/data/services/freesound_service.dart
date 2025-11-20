import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/env/dotenv_loader.dart';
import '../../core/constants.dart';

class FreesoundService {
  /// Busca sonidos relajantes directamente con tu token o client_id
  Future<List<dynamic>> searchSounds(String query) async {
    final url = Uri.parse(
      "${ApiConstants.searchUrl}?query=$query&fields=id,name,license,url,previews",
    );

    final res = await http.get(
      url,
      headers: {
        "Authorization": "Token ${Env.clientSecret}", // o Env.apiToken si usas uno
      },
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return data['results'] ?? [];
    } else {
      print("❌ Error al buscar sonidos: ${res.statusCode} => ${res.body}");
      return [];
    }
  }
}
