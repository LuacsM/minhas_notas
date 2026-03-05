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
      // API atual retorna "aluno_valido"
      valido: (json['valido'] ?? json['aluno_valido'] ?? false) as bool,
      // Considera que existe e-mail institucional se o campo "email" vier preenchido
      emailInstitucionalCadastrado:
          (json['email_institucional_cadastrado'] ?? (json['email'] != null)) as bool,
      mensagem: json['mensagem'] as String?,
      token: json['token_validacao'] as String?,
    );
  }
}
