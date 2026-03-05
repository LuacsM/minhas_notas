import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConfig {
  static String get baseUrl {
    final value = dotenv.env['API_URL'];
    if (value == null || value.isEmpty) {
      const String fallback = 'http://177.66.14.144:3000';
      return fallback;
    }
    return value;
  }
}

