import '../../domain/entities/usuario.dart';
import '../datasources/usuario_local_datasource.dart';
import '../models/usuario_model.dart';
import '../../core/utils/utils.dart';
// Removed unused import

class UsuarioRepository {
  final UsuarioLocalDataSource localDataSource;

  UsuarioRepository(this.localDataSource);

  Future<Usuario?> login(String email, String password) async {
    try {
      final normalizedEmail = email.trim().toLowerCase();
      final usuario = await localDataSource.getUsuarioByEmail(normalizedEmail);
      if (usuario != null && PasswordUtil.verifyPassword(password, usuario.passwordHash)) {
        return usuario;
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> emailExists(String email) async {
    try {
      final normalizedEmail = email.trim().toLowerCase();
      final usuario = await localDataSource.getUsuarioByEmail(normalizedEmail);
      return usuario != null;
    } catch (e) {
      rethrow;
    }
  }

  Future<Usuario> register(String nombre, String email, String password) async {
    try {
      final normalizedEmail = email.trim().toLowerCase();
      final exists = await emailExists(normalizedEmail);
      if (exists) {
        throw Exception('Email already exists');
      }

      final passwordHash = PasswordUtil.hashPassword(password);
      final usuario = UsuarioModel(
        id: 0,
        nombre: nombre,
        email: normalizedEmail,
        passwordHash: passwordHash,
        fechaRegistro: DateTimeUtil.getCurrentIso8601(),
      );

      await localDataSource.createUsuario(usuario);

      // Get the created user
      final created = await localDataSource.getUsuarioByEmail(normalizedEmail);
      if (created == null) {
        throw Exception('Failed to create user');
      }

      return created;
    } catch (e) {
      rethrow;
    }
  }

  Future<Usuario?> getUsuarioById(int id) async {
    try {
      return await localDataSource.getUsuarioById(id);
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Usuario>> getAllUsuarios() async {
    try {
      return await localDataSource.getAllUsuarios();
    } catch (e) {
      rethrow;
    }
  }
}
