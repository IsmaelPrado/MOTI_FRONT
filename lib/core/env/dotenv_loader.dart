import 'package:flutter_dotenv/flutter_dotenv.dart';

class Env {
  static Future<void> load() async {
    await dotenv.load(fileName: ".env");
  }

  static String get clientId => dotenv.env['FREESOUND_CLIENT_ID'] ?? '';
  static String get clientSecret => dotenv.env['FREESOUND_CLIENT_SECRET'] ?? '';
}
