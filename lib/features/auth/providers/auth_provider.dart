import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/models/auth_models.dart';
import '../../../core/repositories/auth_repository.dart';
// Auth State
class AuthState {

  AuthState({
    this.isLoading = false,
    this.user,
    this.token,
    this.error,
    this.isAuthenticated = false,
  });
  final bool isLoading;
  final User? user;
  final String? token;
  final String? error;
  final bool isAuthenticated;

  AuthState copyWith({
    bool? isLoading,
    User? user,
    String? token,
    String? error,
    bool? isAuthenticated,
  }) => AuthState(
      isLoading: isLoading ?? this.isLoading,
      user: user ?? this.user,
      token: token ?? this.token,
      error: error ?? this.error,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );

  AuthState clearError() => copyWith(error: null);
}

// Auth Notifier
class AuthNotifier extends StateNotifier<AuthState> {

  AuthNotifier(this._authRepository) : super(AuthState());
  final AuthRepository _authRepository;

  Future<void> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final response = await _authRepository.login(email, password);
      state = state.copyWith(
        isLoading: false,
        user: response.user,
        token: response.token,
        isAuthenticated: true,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      rethrow;
    }
  }

  Future<void> socialLogin(String provider, String token) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final response = await _authRepository.socialLogin(provider, token);
      state = state.copyWith(
        isLoading: false,
        user: response.user,
        token: response.token,
        isAuthenticated: true,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      rethrow;
    }
  }

  Future<void> logout() async {
    state = state.copyWith(isLoading: true);
    try {
      await _authRepository.logout();
      state = AuthState();
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      rethrow;
    }
  }
}

// Provider
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return AuthNotifier(authRepository);
});
