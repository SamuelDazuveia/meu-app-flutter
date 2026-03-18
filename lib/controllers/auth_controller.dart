import '../services/auth_service.dart';
import '../models/user_model.dart';

// Controller faz a ponte entre View e Service

class AuthController {

  // Instancia o serviço
  final AuthService _service = AuthService();

  // Método que será chamado pela tela
  Future<UserModel?> login(String email, String password) async {

    // Chama o serviço
    bool success = await _service.login(email, password);

    // Se autenticar com sucesso
    if (success) {

      // Retorna um objeto UserModel
      return UserModel(email: email);
    }

    // Se falhar, retorna null
    return null;
  }
}