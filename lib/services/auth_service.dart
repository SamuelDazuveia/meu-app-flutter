// Service é responsável por comunicação externa
// Aqui simulamos um login.
// Depois pode ser substituído por Firebase.

class AuthService {

  // Método assíncrono que simula autenticação
  Future<bool> login(String email, String password) async {

    // Simula tempo de resposta de servidor
    await Future.delayed(const Duration(seconds: 1));

    // Regra simples de validação
    if (email == "admin@email.com" && password == "123456") {
      return true;
    }

    return false;
  }
}