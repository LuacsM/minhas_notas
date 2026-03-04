import 'package:flutter/material.dart';
import 'package:minhas_notas/widgets/custom_input.dart'; // ajuste conforme o seu caminho real

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _senhaController = TextEditingController();
  bool _obscurePassword = true;
  bool _rememberMe = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey('login'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),

        CustomField(
          controller: _emailController,
          hintText: "E-mail",
          prefixIcon: const Icon(Icons.email_outlined),
        ),

        const SizedBox(height: 16),

        CustomField(
          controller: _senhaController,
          hintText: "Senha",
          obscureText: _obscurePassword,
          isPassword: true,
          prefixIcon: const Icon(Icons.lock_outline),
          suffixIcon: IconButton(
            icon: Icon(
              _obscurePassword ? Icons.visibility_off : Icons.visibility,
            ),
            onPressed: () {
              setState(() {
                _obscurePassword = !_obscurePassword;
              });
            },
          ),
        ),

        const SizedBox(height: 8),

        Row(
          children: [ 
          TextButton(
                onPressed: () {
                  // TODO: implementar recuperação de senha
                },
                child: const Text("Esqueceu sua Senha?", style: TextStyle(color: Color(0xff07384A),),),
              ),
            ],
        ),

        const SizedBox(height: 16),

        SizedBox(
          height: 56,
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(32),
              ),
            ),
            onPressed: () {
              // TODO: implementar login
              final email = _emailController.text;
              final senha = _senhaController.text;
              debugPrint('Login com: $email / $senha');
            },
            child: const Text(
              "Iniciar Seção",
              style: TextStyle(fontSize: 16, fontFamily: 'Inter'),
            ),
          ),
        ),

        const SizedBox(height: 12),
        SizedBox(
          height: 56,
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xffffffff),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(32),
              ),
            ),
            onPressed: () {
              // TODO: implementar ajuda com acesso
             
            },
            child: const Text(
              "Estás com Dificuldade de Acesso?",
              style: TextStyle(fontSize: 16, fontFamily: 'Inter', color: Color(0xff07384A)),
            ),
          ),
        ),

      
      ],
    );
  }
}
