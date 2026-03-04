import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:minhas_notas/services/validar_codigo_service.dart';

class EstudanteCodigoScreen extends StatefulWidget {
  const EstudanteCodigoScreen({super.key});

  @override
  State<EstudanteCodigoScreen> createState() => _EstudanteCodigoScreenState();
}

class _EstudanteCodigoScreenState extends State<EstudanteCodigoScreen> {
  // Mudança 2: Defina o codeLength como 6
  final int codeLength = 6;
  late List<TextEditingController> controllers;
  late List<FocusNode> focusNodes;

  bool _loading = false;
  String? _mensagemErro;
  String? _email;

  @override
  void initState() {
    super.initState();
    controllers = List.generate(codeLength, (_) => TextEditingController());
    focusNodes = List.generate(codeLength, (_) => FocusNode());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Mudança 1: Recebe o e-mail da tela anterior
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    _email = args?['email'];
  }

  @override
  void dispose() {
    for (final controller in controllers) {
      controller.dispose();
    }
    for (final node in focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void handleInput(String value, int index) {
    if (value.isNotEmpty) {
      if (index < codeLength - 1) {
        FocusScope.of(context).requestFocus(focusNodes[index + 1]);
      } else {
        FocusScope.of(context).unfocus();
      }
    }
    setState(() {});
  }

  Color getFieldColor(String value) {
    return value.isEmpty ? const Color(0xFFF0F0F2) : Colors.white;
  }

  void _handleBackspace(RawKeyEvent event, int index) {
    if (event is RawKeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.backspace) {
      if (controllers[index].text.isNotEmpty) {
        controllers[index].clear();
        setState(() {});
      } else if (index > 0) {
        FocusScope.of(context).requestFocus(focusNodes[index - 1]);
      }
    }
  }

  Future<void> _validarCodigo() async {
    final codigo = controllers.map((c) => c.text).join();

    if (codigo.length != codeLength) {
      setState(() {
        _mensagemErro = "Digite os 6 dígitos do código.";
      });
      return;
    }

    setState(() {
      _loading = true;
      _mensagemErro = null;
    });

    try {
      // Mudança 3: Chama a rota POST /validar_codigo
      final tokenCadastro = await ValidarCodigoService.validar(
        email: _email!,
        codigo: codigo,
      );

      Navigator.pushNamed(context, '/estudante-senha', arguments: {
        'token': tokenCadastro,
      });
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
              "Confirme o Código",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xff041023)),
            ),
            const SizedBox(height: 8),
            const Text(
              "Enviamos um código para seu e-mail institucional.",
              style: TextStyle(fontSize: 16, color: Color(0xff454F60)),
            ),
            const SizedBox(height: 16),

            if (_mensagemErro != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Text(
                  _mensagemErro!,
                  style: const TextStyle(color: Colors.red, fontSize: 14),
                ),
              ),

            // Cria 6 campos de entrada, conforme codeLength = 6
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(codeLength, (index) {
                return RawKeyboardListener(
                  focusNode: FocusNode(),
                  onKey: (event) => _handleBackspace(event, index),
                  child: Container(
                    width: 48,
                    height: 64,
                    decoration: BoxDecoration(
                      color: getFieldColor(controllers[index].text),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: TextField(
                      controller: controllers[index],
                      focusNode: focusNodes[index],
                      keyboardType: TextInputType.number,
                      maxLength: 1,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff041023),
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        counterText: '',
                      ),
                      onChanged: (value) => handleInput(value, index),
                    ),
                  ),
                );
              }),
            ),

            const SizedBox(height: 16),
            TextButton(
              onPressed: () {
                // TODO: implementar reenvio do código por email
              },
              child: const Text("Reenviar Código por Email"),
            ),
            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff219653),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: _loading ? null : _validarCodigo,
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
                        "Confirmar Código",
                        style: TextStyle(fontSize: 16, fontFamily: 'Inter', color: Colors.white),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
