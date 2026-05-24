import '../../domain/entities/usuario.dart';

class UsuarioModel extends Usuario {
  UsuarioModel({
    required super.id,
    required super.nombre,
    required super.email,
    required super.passwordHash,
    required super.fechaRegistro,
  });

  factory UsuarioModel.fromJson(Map<String, dynamic> json) {
    return UsuarioModel(
      id: json['id'] as int,
      nombre: json['nombre'] as String,
      email: json['email'] as String,
      passwordHash: json['password_hash'] as String,
      fechaRegistro: json['fecha_registro'] as String,
    );
  }

  factory UsuarioModel.fromEntity(Usuario usuario) {
    return UsuarioModel(
      id: usuario.id,
      nombre: usuario.nombre,
      email: usuario.email,
      passwordHash: usuario.passwordHash,
      fechaRegistro: usuario.fechaRegistro,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'email': email,
      'password_hash': passwordHash,
      'fecha_registro': fechaRegistro,
    };
  }
}
