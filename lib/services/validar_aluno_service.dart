import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_config.dart';

class ValidarAlunoService {
  static Future<Map<String, dynamic>> validarAluno({
    required String codigo,
    required String nome,
    required String nascimento,
    required String cpf,
  }) async {
    final uri = Uri.parse(
      '${ApiConfig.baseUrl}/aluno/validar_aluno',
    ).replace(
      queryParameters: {
        'codigo': codigo,
        'nome': nome,
        'nascimento': nascimento,
        'cpf': cpf,
      },
    );

    final response = await http.get(uri, headers: {
      'accept': 'application/json',
    });

    if (response.statusCode == 200) {
      final decoded = json.decode(utf8.decode(response.bodyBytes));
      return decoded;
    } else {
      throw Exception('Erro ao validar aluno');
    }
  }
}
