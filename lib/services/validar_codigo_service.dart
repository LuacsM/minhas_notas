import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_config.dart';

class ValidarCodigoService {
  static Future<String> validar({
    required String email,
    required String codigo,
  }) async {
    final url = Uri.parse('${ApiConfig.baseUrl}/auth/validar_codigo');

    final response = await http.post(
      url,
      headers: {
        'accept': 'application/json',
        'Content-Type': 'application/json',
      },
      body: json.encode({
        'email': email,
        'codigo': codigo,
      }),
    );

    if (response.statusCode == 200) {
      final data = json.decode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      final token = data['token_para_cadastro'] as String?;
      if (token == null || token.isEmpty) {
        throw Exception('Resposta inválida: token_para_cadastro não encontrado');
      }
      return token;
    } else {
      final error = json.decode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>?;
      throw Exception(error?['detail'] ?? 'Erro ao validar código');
    }
  }
}
