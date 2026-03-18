import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../routes/app_routes.dart';

// Tela simples que recebe argumento
class HomePage extends StatelessWidget {

  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {

    // Recupera o argumento enviado
    final user =
        ModalRoute.of(context)!.settings.arguments as UserModel;

    return Scaffold(

      appBar: AppBar(title: const Text("Home")),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              "Bem-vindo ${user.email}",
              style: const TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {

                // Retorna para login
                Navigator.pushReplacementNamed(
                  context,
                  AppRoutes.login,
                );
              },
              child: const Text("Sair"),
            ),
          ],
        ),
      ),
    );
  }
}