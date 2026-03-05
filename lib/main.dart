import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'core/theme/app_theme.dart';
import 'screens/auth/acesso_screen.dart';
import 'screens/auth/estudante/estudante_dados_screen.dart';
import 'screens/auth/estudante/estudante_email_screen.dart';
import 'screens/auth/estudante/estudante_codigo_screen.dart';
import 'screens/auth/estudante/estudante_senha_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Minhas Notas',
      theme: AppTheme.theme,
      debugShowCheckedModeBanner: false,
      home: const AcessoScreen(),
      routes: {
        '/estudante-dados': (context) => const EstudanteDadosScreen(),
        '/estudante-email': (context) => const EstudanteEmailScreen(),
        '/estudante-codigo': (context) => const EstudanteCodigoScreen(),
        '/estudante-senha': (context) => const EstudanteSenhaScreen(),
      },
    );
  }
}
