import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:minhas_notas/widgets/custom_input.dart';

import 'package:minhas_notas/services/validar_aluno_service.dart';
import 'package:minhas_notas/models/validar_aluno_response.dart';

class EstudanteDadosScreen extends StatefulWidget {
  const EstudanteDadosScreen({super.key});

  @override
  State<EstudanteDadosScreen> createState() => _EstudanteDadosScreenState();
}

class _EstudanteDadosScreenState extends State<EstudanteDadosScreen> {
  final TextEditingController codigoController = TextEditingController();
  final TextEditingController nomeController = TextEditingController();
  final TextEditingController nascimentoController = TextEditingController();
  final TextEditingController cpfController = TextEditingController();

  final FocusNode codigoFocus = FocusNode();
  final FocusNode nomeFocus = FocusNode();
  final FocusNode nascimentoFocus = FocusNode();
  final FocusNode cpfFocus = FocusNode();

  final matriculaFormatter = MaskTextInputFormatter(mask: '#######-#', filter: {"#": RegExp(r'[0-9]')});
  final dataFormatter = MaskTextInputFormatter(mask: '##/##/####', filter: {"#": RegExp(r'[0-9]')});
  final cpfFormatter = MaskTextInputFormatter(mask: '###.###.###-##', filter: {"#": RegExp(r'[0-9]')});

  String? _mensagemErro;
  bool _loading = false;

  bool _validarCampos() {
    final codigo = codigoController.text.trim();
    final nome = nomeController.text.trim();
    final nascimento = nascimentoController.text.trim();
    final cpf = cpfController.text.replaceAll(RegExp(r'\D'), '');

    if (codigo.length != 9 || !codigo.contains('-')) {
      _mensagemErro = 'Informe um código de matrícula válido.';
      return false;
    }

    if (nome.isEmpty) {
      _mensagemErro = 'Nome não pode estar vazio.';
      return false;
    }

    if (nascimento.length != 10 || !RegExp(r'\d{2}/\d{2}/\d{4}').hasMatch(nascimento)) {
      _mensagemErro = 'Informe uma data de nascimento válida.';
      return false;
    }

    if (cpf.length != 11) {
      _mensagemErro = 'Informe um CPF válido com 11 dígitos.';
      return false;
    }

    return true;
  }

  void _submitForm() async {
    if (!_validarCampos()) {
      setState(() {}); // apenas para atualizar a mensagem de erro
      return;
    }

    setState(() {
      _loading = true;
      // _mensagemErro = null;
    });

    final codigo = codigoController.text.trim();
    final nome = nomeController.text.trim();
    final nascimento = nascimentoController.text.trim();
    final cpf = cpfController.text.replaceAll(RegExp(r'\D'), '');

    try {
      final json = await ValidarAlunoService.validarAluno(
        codigo: codigo,
        nome: nome,
        nascimento: nascimento,
        cpf: cpf,
      );

      final resposta = ValidarAlunoResponse.fromJson(json);

      if (!resposta.valido) {
        setState(() {
          _mensagemErro = resposta.mensagem ?? 'Dados inválidos';
          _loading = false;
        });
        return;
      }

      if (!resposta.emailInstitucionalCadastrado) {
        setState(() {
          _mensagemErro = resposta.mensagem ?? 'E-mail institucional não encontrado';
          _loading = false;
        });
        return;
      }

      Navigator.pushNamed(context, '/estudante-email', arguments: {
        'token': resposta.token,
      });

      setState(() {
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _mensagemErro = 'Erro ao validar dados';
        _loading = false;
      });
    }
  }

  @override
  void dispose() {
    codigoFocus.dispose();
    nomeFocus.dispose();
    nascimentoFocus.dispose();
    cpfFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ACESSO COMO ESTUDANTE", style: TextStyle(fontSize: 16)),
        leading: const BackButton(),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Informe seus dados",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xff041023)),
            ),
            const SizedBox(height: 8),
            const Text(
              "Para acessar o app pela primeira vez, é necessário que seus dados estejam atualizados na secretaria da escola. Caso não saiba seu código de matrícula, solicite à sua escola.",
              style: TextStyle(color: Color(0xff454F60)),
            ),
            

            if (_mensagemErro != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 16, top: 16),
                child: Text(
                  _mensagemErro!,
                  style: const TextStyle(color: Colors.red, fontSize: 14),
                ),
              ) else const SizedBox(height: 24),
              

            CustomField(
              controller: codigoController,
              hintText: "Seu Código de Matrícula",
              prefixIcon: const Icon(Icons.school_outlined),
              inputFormatters: [matriculaFormatter],
              keyboardType: TextInputType.number,
              focusNode: codigoFocus,
              onSubmitted: (_) => FocusScope.of(context).requestFocus(nomeFocus),
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 16),

            CustomField(
              controller: nomeController,
              hintText: "Nome Completo",
              prefixIcon: const Icon(Icons.person_outline),
              textCapitalization: TextCapitalization.characters,
              focusNode: nomeFocus,
              onSubmitted: (_) => FocusScope.of(context).requestFocus(nascimentoFocus),
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 16),

            CustomField(
              controller: nascimentoController,
              hintText: "Data de Nascimento",
              prefixIcon: const Icon(Icons.calendar_today_outlined),
              inputFormatters: [dataFormatter],
              keyboardType: TextInputType.number,
              focusNode: nascimentoFocus,
              onSubmitted: (_) => FocusScope.of(context).requestFocus(cpfFocus),
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 16),

            CustomField(
              controller: cpfController,
              hintText: "CPF",
              prefixIcon: const Icon(Icons.badge_outlined),
              inputFormatters: [cpfFormatter],
              keyboardType: TextInputType.number,
              focusNode: cpfFocus,
              onSubmitted: (_) => _submitForm(),
              textInputAction: TextInputAction.done,
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: _loading ? null : _submitForm,
                child: _loading
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white,
                        ),
                      )
                    : const Text(
                        "Prosseguir",
                        style: TextStyle(fontSize: 16, fontFamily: 'Inter'),
                      ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
