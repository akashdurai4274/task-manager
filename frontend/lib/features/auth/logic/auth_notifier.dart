import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/auth/repository/auth_remote_repository.dart';
import 'package:frontend/models/user_model.dart';

part 'auth_state.dart';

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRemoteRepository authRemoteRepository;
  AuthNotifier(this.authRemoteRepository) : super(AuthInitial());

  void signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      state = AuthLoading();

      await authRemoteRepository.signUp(
        name: name,
        email: email,
        password: password,
      );

      state = AuthSignUp();
    } catch (e) {
      state = AuthError(e.toString());
    }
  }

  Future<void> checkAuthStatuts() async {
    state = AuthLoading();
    final token = await authRemoteRepository.tryAutoLogin();
    if (token != null) {
      state = Authenticated(token);
    }
  }

  Future<void> login(String email, String password) async {
    state = AuthLoading();
    try {
      final token = authRemoteRepository.login(email, password);
      state = Authenticated(token.toString());
    } catch (e) {
      state = UnAuthenticated("login failed");
    }
  }

  Future<void> logout() async {
    await authRemoteRepository.logout();
    state = UnAuthenticated();
  }
}
