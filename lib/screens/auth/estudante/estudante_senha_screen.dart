import 'package:flutter/material.dart';
import 'package:minhas_notas/services/cadastrar_senha_service.dart';
import 'package:minhas_notas/widgets/custom_input.dart';

class EstudanteSenhaScreen extends StatefulWidget {
  const EstudanteSenhaScreen({super.key});

  @override
  State<EstudanteSenhaScreen> createState() => _EstudanteSenhaScreenState();
}

class _EstudanteSenhaScreenState extends State<EstudanteSenhaScreen> {
  final TextEditingController senhaController = TextEditingController();
  final TextEditingController confirmarSenhaController = TextEditingController();

  bool _loading = false;
  String? _mensagemErro;
  String? _token;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    _token = args?['token'];
  }

  void _submit() async {
    final senha = senhaController.text.trim();
    final confirmar = confirmarSenhaController.text.trim();

    if (senha.isEmpty || confirmar.isEmpty) {
      setState(() {
        _mensagemErro = 'Preencha todos os campos';
      });
      return;
    }

    if (senha != confirmar) {
      setState(() {
        _mensagemErro = 'As senhas não coincidem';
      });
      return;
    }

    setState(() {
      _loading = true;
      _mensagemErro = null;
    });

    try {
      final msg = await CadastrarSenhaService.cadastrar(
        token: _token!,
        senha: senha,
      );

      // Sucesso — você pode exibir um SnackBar ou navegar
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Tudo certo!"),
          content: Text(msg),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // fecha diálogo
                Navigator.popUntil(context, ModalRoute.withName('/')); // volta ao início
              },
              child: const Text("OK"),
            ),
          ],
        ),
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
              "Crie sua senha",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xff041023)),
            ),
            const SizedBox(height: 8),
            const Text("Esta será a senha de acesso ao aplicativo.",
                style: TextStyle(fontSize: 16, color: Color(0xff454F60))),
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
              controller: senhaController,
              hintText: "Senha",
              prefixIcon: const Icon(Icons.lock_outline),
              obscureText: true,
              isPassword: true,
            ),
            const SizedBox(height: 16),

            CustomField(
              controller: confirmarSenhaController,
              hintText: "Confirme a senha",
              prefixIcon: const Icon(Icons.lock_outline),
              obscureText: true,
              isPassword: true,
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
                onPressed: _loading ? null : _submit,
                child: _loading
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white,
                        ),
                      )
                    : const Text("Finalizar Cadastro",
                        style: TextStyle(fontSize: 16, fontFamily: 'Inter')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
