import 'dart:convert';
import 'package:http/http.dart' as http;

class CadastrarSenhaService {
  static Future<String> cadastrar({
    required String token,
    required String senha,
  }) async {
    final url = Uri.parse('http://177.66.14.144:5000/cadastrar_senha');

    final response = await http.post(
      url,
      headers: {
        'accept': 'application/json',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: json.encode({
        'senha': senha,
      }),
    );

    if (response.statusCode == 200) {
      final data = json.decode(utf8.decode(response.bodyBytes));
      return data['mensagem'] ?? 'Senha cadastrada com sucesso.';
    } else {
      final error = json.decode(utf8.decode(response.bodyBytes));
      throw Exception(error['detail'] ?? 'Erro ao cadastrar senha');
    }
  }
}
