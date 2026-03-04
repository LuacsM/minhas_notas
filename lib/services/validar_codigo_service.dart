import 'dart:convert';
import 'package:http/http.dart' as http;

class ValidarCodigoService {
  static Future<String> validar({
    required String email,
    required String codigo,
  }) async {
    final url = Uri.parse('http://177.66.14.144:5000/validar_codigo');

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
      final data = json.decode(utf8.decode(response.bodyBytes));
      return data['token_para_cadastro'];
    } else {
      final error = json.decode(utf8.decode(response.bodyBytes));
      throw Exception(error['detail'] ?? 'Erro ao validar código');
    }
  }
}
