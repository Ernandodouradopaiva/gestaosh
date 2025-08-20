import 'package:gestaosh/core/models/user_model.dart';
import 'package:gestaosh/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryMock implements AuthRepository {
  @override
  Future<void> signInWithEmailAndPassword(String email, String password) async {
    // Simular delay
    await Future<void>.delayed(const Duration(seconds: 1));
    
    // Mock de autenticação bem-sucedida
    if (email == 'teste@teste.com' && password == '123456') {
      return;
    } else {
      throw Exception('Email ou senha incorretos');
    }
  }

  @override
  Future<void> signUpWithEmailAndPassword(
    String email,
    String password,
    String name,
  ) async {
    // Simular delay
    await Future<void>.delayed(const Duration(seconds: 1));
    
    // Mock de registro bem-sucedido
    if (email.isNotEmpty && password.length >= 6 && name.isNotEmpty) {
      return;
    } else {
      throw Exception('Dados inválidos para registro');
    }
  }

  @override
  Future<void> signOut() async {
    // Simular delay
    await Future<void>.delayed(const Duration(milliseconds: 500));
  }

  @override
  Future<void> resetPassword(String email) async {
    // Simular delay
    await Future<void>.delayed(const Duration(seconds: 1));
    
    if (email.isNotEmpty) {
      return;
    } else {
      throw Exception('Email inválido');
    }
  }

  @override
  Future<UserModel> getUserById(String uid) async {
    // Simular delay
    await Future<void>.delayed(const Duration(milliseconds: 500));
    
    // Retornar um usuário mock
    return UserModel(
      id: uid,
      email: 'teste@teste.com',
      name: 'Usuário Teste',
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      updatedAt: DateTime.now(),
    );
  }

  @override
  Future<void> updateUserProfile(UserModel user) async {
    // Simular delay
    await Future<void>.delayed(const Duration(seconds: 1));
    
    if (user.name.isNotEmpty) {
      return;
    } else {
      throw Exception('Nome não pode estar vazio');
    }
  }
}
