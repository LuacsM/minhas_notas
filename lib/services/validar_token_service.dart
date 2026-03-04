import 'dart:convert';
import 'package:http/http.dart' as http;

class ValidarTokenService {
  static Future<String> validar({
    required String token,
    required String email,
  }) async {
    final url = Uri.parse(
        'http://177.66.14.144:5000/validar_token?token=$token&email=$email');

    final response = await http.get(url, headers: {
      'accept': 'application/json',
    });

    if (response.statusCode == 200) {
      // Aqui não decodifica JSON, retorna como string simples
      return utf8.decode(response.bodyBytes);
    } else {
      final error = json.decode(utf8.decode(response.bodyBytes));
      throw Exception(error['detail'] ?? 'Erro ao validar token');
    }
  }
}
