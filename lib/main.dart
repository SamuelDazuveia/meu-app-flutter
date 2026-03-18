// Importa a biblioteca principal do Flutter
import 'package:flutter/material.dart';

// Importação das rotas nomeadas
import 'routes/app_routes.dart';

// Importação das telas (Views)
import 'views/login_page.dart';
import 'views/home_page.dart';

// Função principal do aplicativo
void main() {
  // runApp inicializa a árvore de widgets
  runApp(const MeuApp());
}

// Widget raiz da aplicação
class MeuApp extends StatelessWidget {

  // Construtor constante (boa prática para widgets imutáveis)
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {

    // MaterialApp é o núcleo da aplicação Flutter
    return MaterialApp(

      // Remove banner DEBUG
      debugShowCheckedModeBanner: false,

      // Define qual tela inicia primeiro
      initialRoute: AppRoutes.login,

      // Mapeamento das rotas nomeadas
      routes: {

        // Quando a rota "/" for chamada, abre LoginPage
        AppRoutes.login: (context) => const LoginPage(),

        // Quando a rota "/home" for chamada, abre HomePage
        AppRoutes.home: (context) => const HomePage(),
      },
    );
  }
}