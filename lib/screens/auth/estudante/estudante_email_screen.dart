import 'package:flutter/material.dart';
import 'package:minhas_notas/services/validar_token_service.dart';
import 'package:minhas_notas/widgets/custom_input.dart';

class EstudanteEmailScreen extends StatefulWidget {
  const EstudanteEmailScreen({super.key});

  @override
  State<EstudanteEmailScreen> createState() => _EstudanteEmailScreenState();
}

class _EstudanteEmailScreenState extends State<EstudanteEmailScreen> {
  final TextEditingController emailController = TextEditingController();
  final FocusNode emailFocus = FocusNode();

  bool _loading = false;
  bool _resetado = false;
  String? _mensagemErro;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_resetado) {
      setState(() {
        _loading = false;
        _resetado = true;
      });
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    emailFocus.dispose();
    super.dispose();
  }

  bool isEmailValid(String email) {
    final regex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
    return regex.hasMatch(email);
  }

  void _submit(String token) async {
    final email = emailController.text.trim();

    if (!isEmailValid(email)) {
      setState(() {
        _mensagemErro = "Digite um e-mail válido";
      });
      return;
    }

    setState(() {
      _loading = true;
    });

    try {
      final mensagem = await ValidarTokenService.validar(
        token: token,
        email: email,
      );

      Navigator.pushNamed(
        context,
        '/estudante-codigo',
        arguments: {
          'email': email,
          'mensagem': mensagem,
        },
      );
    } catch (e) {
      setState(() {
        _mensagemErro = e.toString().replaceAll("Exception: ", "");
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final token = args?['token'] as String?;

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
              "Confirme seu e-mail institucional",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF041023)),
            ),
            const SizedBox(height: 8),
            const Text(
              "Enviaremos um código para este e-mail. Certifique-se de que ele está correto.",
              style: TextStyle(fontSize: 16, color: Color(0xff454F60)),
            ),
            const SizedBox(height: 24),

            if (_mensagemErro != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Text(
                  _mensagemErro!,
                  style: const TextStyle(color: Colors.red, fontSize: 14),
                ),
              ),

            CustomField(
              controller: emailController,
              hintText: "E-mail",
              prefixIcon: const Icon(Icons.email_outlined),
              focusNode: emailFocus,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) {
                if (token != null) _submit(token);
              },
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
                onPressed: _loading || token == null ? null : () => _submit(token),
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
