import 'dart:convert';
import 'package:http/http.dart' as http;

class ValidarAlunoService {
  static Future<Map<String, dynamic>> validarAluno({
    required String codigo,
    required String nome,
    required String nascimento,
    required String cpf,
  }) async {
    final uri = Uri.parse(
      'http://177.66.14.144:5000/validar_aluno?codigo=$codigo&nome=$nome&nascimento=$nascimento&cpf=$cpf',
    );

    final response = await http.get(uri, headers: {
      'accept': 'application/json',
    });

    if (response.statusCode == 200) {
      final decoded = json.decode(utf8.decode(response.bodyBytes)); // <- aqui
      return decoded;
    } else {
      throw Exception('Erro ao validar aluno');
    }
  }
}
