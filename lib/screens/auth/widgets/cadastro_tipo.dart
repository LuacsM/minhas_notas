import 'package:flutter/material.dart';

class CadastroTipo extends StatelessWidget {
  const CadastroTipo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey('cadastro'),
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 32),

        // Opções de perfil (Estudante e Responsável)
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildPerfilCard(
              context,
              label: "Estudante",
              image: 'assets/images/estudante.png',
              onTap: () {
                Navigator.pushNamed(context, '/estudante-dados');
              },
            ),
            _buildPerfilCard(
              context,
              label: "Responsável",
              image: 'assets/images/responsavel.png',
              onTap: () {
                // TODO: Navegar para fluxo do responsável
              },
            ),
          ],
        ),

        const SizedBox(height: 32),

        // Título + Texto de apoio
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              Text(
                "Como você deseja acessar o aplicativo?",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF07384A),
                ),
              ),
              SizedBox(height: 8),
              Text(
                "Toque na opção que mais se encaixa no seu perfil para continuar o cadastro.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 29),
      ],
    );
  }

  Widget _buildPerfilCard(
    BuildContext context, {
    required String label,
    required String image,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.grey[100],
            ),
            padding: const EdgeInsets.all(8),
            child: Image.asset(
              image,
              height: 100,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

