import 'package:flutter/material.dart';
import 'widgets/login_form.dart';
import 'widgets/cadastro_tipo.dart';
import 'widgets/top_navbar.dart'; // Import da nova navbar

enum AuthMode { login, cadastro }

class AcessoScreen extends StatefulWidget {
  const AcessoScreen({super.key});

  @override
  State<AcessoScreen> createState() => _AcessoScreenState();
}

class _AcessoScreenState extends State<AcessoScreen> {
  AuthMode _authMode = AuthMode.login;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const TopNavbar(), // substituindo a imagem de fundo pelo componente navbar
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Toggle
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: Row(
                      children: [
                        _buildToggleButton("Iniciar Seção", AuthMode.login),
                        _buildToggleButton("Cadastro", AuthMode.cadastro),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    "Bem Vindo! 👋",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF07384A),
                    ),
                  ),

                  const SizedBox(height: 16),

                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: _authMode == AuthMode.login
                        ? const LoginForm()
                        : const CadastroTipo(),
                  ),

                  const SizedBox(height: 36),

                  // Footer
                  Center(
                    child: Image.asset(
                      'assets/images/detin_footer.png',
                      height: 32,
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),

        ],
      ),
    );
  }

  Expanded _buildToggleButton(String label, AuthMode mode) {
    final isActive = _authMode == mode;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _authMode = mode),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isActive ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(32),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              fontFamily: 'Inter',
              color: isActive ? Theme.of(context).colorScheme.secondary : Colors.grey,
            ),
          ),
        ),
      ),
    );
  }
}
