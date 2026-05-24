import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/usuario.dart';
import 'providers.dart';

class AuthState {
  final bool isLoading;
  final Usuario? usuario;
  final String? error;
  final bool isAuthenticated;

  AuthState({
    this.isLoading = false,
    this.usuario,
    this.error,
    this.isAuthenticated = false,
  });

  AuthState copyWith({
    bool? isLoading,
    Usuario? usuario,
    String? error,
    bool? isAuthenticated,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      usuario: usuario ?? this.usuario,
      error: error ?? this.error,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }
}

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() {
    return AuthState();
  }

  Future<bool> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final repository = ref.read(usuarioRepositoryProvider);
      final usuario = await repository.login(email, password);

      if (usuario != null) {
        state = state.copyWith(
          usuario: usuario,
          isAuthenticated: true,
          isLoading: false,
        );
        return true;
      } else {
        state = state.copyWith(
          error: 'Invalid email or password',
          isLoading: false,
        );
        return false;
      }
    } catch (e) {
      state = state.copyWith(
        error: e.toString(),
        isLoading: false,
      );
      return false;
    }
  }

  Future<bool> register(String nombre, String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final repository = ref.read(usuarioRepositoryProvider);
      final usuario = await repository.register(nombre, email, password);

      state = state.copyWith(
        usuario: usuario,
        isAuthenticated: true,
        isLoading: false,
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        error: e.toString(),
        isLoading: false,
      );
      return false;
    }
  }

  void logout() {
    state = AuthState();
  }
}

final authStateProvider = NotifierProvider<AuthNotifier, AuthState>(
  () => AuthNotifier(),
);
