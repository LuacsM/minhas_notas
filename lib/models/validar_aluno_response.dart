class ValidarAlunoResponse {
  final bool valido;
  final bool emailInstitucionalCadastrado;
  final String? mensagem;
  final String? token;

  ValidarAlunoResponse({
    required this.valido,
    required this.emailInstitucionalCadastrado,
    this.mensagem,
    this.token,
  });

  factory ValidarAlunoResponse.fromJson(Map<String, dynamic> json) {
    return ValidarAlunoResponse(
      valido: json['valido'],
      emailInstitucionalCadastrado: json['email_institucional_cadastrado'] ?? false,
      mensagem: json['mensagem'],
      token: json['token_validacao'],
    );
  }
}
