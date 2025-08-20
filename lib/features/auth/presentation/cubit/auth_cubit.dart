import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gestaosh/core/models/user_model.dart';
import 'package:gestaosh/features/auth/domain/entities/auth_state.dart';
import 'package:gestaosh/features/auth/domain/repositories/auth_repository.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._authRepository) : super(const AuthState.unauthenticated()) {
    // Inicializar como não autenticado
  }

  final AuthRepository _authRepository;

  Future<void> signInWithEmailAndPassword(String email, String password) async {
    try {
      emit(const AuthState.loading());
      await _authRepository.signInWithEmailAndPassword(email, password);
      
      // Se chegou aqui, a autenticação foi bem-sucedida
      final UserModel user = await _authRepository.getUserById('mock-user-id');
      emit(AuthState.authenticated(user));
    } catch (e) {
      emit(AuthState.error(e.toString()));
    }
  }

  Future<void> signUpWithEmailAndPassword(
    String email,
    String password,
    String name,
  ) async {
    try {
      emit(const AuthState.loading());
      await _authRepository.signUpWithEmailAndPassword(email, password, name);
      
      // Se chegou aqui, o registro foi bem-sucedido
      final UserModel user = await _authRepository.getUserById('mock-user-id');
      emit(AuthState.authenticated(user));
    } catch (e) {
      emit(AuthState.error(e.toString()));
    }
  }

  Future<void> signOut() async {
    try {
      emit(const AuthState.loading());
      await _authRepository.signOut();
      emit(const AuthState.unauthenticated());
    } catch (e) {
      emit(AuthState.error(e.toString()));
    }
  }

  Future<void> resetPassword(String email) async {
    try {
      emit(const AuthState.loading());
      await _authRepository.resetPassword(email);
      emit(const AuthState.unauthenticated());
    } catch (e) {
      emit(AuthState.error(e.toString()));
    }
  }
}
