import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_config.dart';

class ValidarTokenService {
  static Future<String> validar({
    required String token,
    required String email,
  }) async {
    final url = Uri.parse(
      '${ApiConfig.baseUrl}/auth/validar_token',
    ).replace(
      queryParameters: {
        'token': token,
        'email': email,
      },
    );

    final response = await http.get(url, headers: {
      'accept': 'application/json',
    });

    if (response.statusCode == 200) {
      final data = json.decode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      // API retorna { "mensagem": "Código enviado", "email": "..." }
      return (data['mensagem'] as String?) ?? 'Código enviado';
    } else {
      final error = json.decode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      throw Exception(error['detail'] ?? 'Erro ao validar token');
    }
  }
}
