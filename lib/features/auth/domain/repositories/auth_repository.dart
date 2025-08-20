import 'package:gestaosh/core/models/user_model.dart';

abstract class AuthRepository {
  Future<void> signInWithEmailAndPassword(String email, String password);
  Future<void> signUpWithEmailAndPassword(String email, String password, String name);
  Future<void> signOut();
  Future<void> resetPassword(String email);
  Future<UserModel> getUserById(String uid);
  Future<void> updateUserProfile(UserModel user);
}
