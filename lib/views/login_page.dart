import 'package:flutter/material.dart';
import '../controllers/auth_controller.dart';
import '../routes/app_routes.dart';

// StatefulWidget porque há controle de estado
class LoginPage extends StatefulWidget {

  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  // Controladores capturam texto digitado
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Instância do controller
  final AuthController _controller = AuthController();

  // Variável para mostrar loading
  bool _isLoading = false;

  // Método de login
  void _login() async {

    // Atualiza estado para mostrar loading
    setState(() => _isLoading = true);

    // Chama controller
    final user = await _controller.login(
      _emailController.text,
      _passwordController.text,
    );

    // Remove loading
    setState(() => _isLoading = false);

    // Se usuário válido
    if (user != null) {

      // Navega enviando o objeto como argumento
      Navigator.pushReplacementNamed(
        context,
        AppRoutes.home,
        arguments: user,
      );

    } else {

      // Mostra erro
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login inválido")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              const Text(
                "Login",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: "Senha",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              _isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: _login,
                      child: const Text("Entrar"),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}