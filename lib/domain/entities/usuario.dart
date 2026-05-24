class Usuario {
  final int id;
  final String nombre;
  final String email;
  final String passwordHash;
  final String fechaRegistro;

  Usuario({
    required this.id,
    required this.nombre,
    required this.email,
    required this.passwordHash,
    required this.fechaRegistro,
  });

  factory Usuario.fromMap(Map<String, dynamic> map) {
    return Usuario(
      id: map['id'] as int,
      nombre: map['nombre'] as String,
      email: map['email'] as String,
      passwordHash: map['password_hash'] as String,
      fechaRegistro: map['fecha_registro'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'email': email,
      'password_hash': passwordHash,
      'fecha_registro': fechaRegistro,
    };
  }

  Usuario copyWith({
    int? id,
    String? nombre,
    String? email,
    String? passwordHash,
    String? fechaRegistro,
  }) {
    return Usuario(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      email: email ?? this.email,
      passwordHash: passwordHash ?? this.passwordHash,
      fechaRegistro: fechaRegistro ?? this.fechaRegistro,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Usuario &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          email == other.email;

  @override
  int get hashCode => id.hashCode ^ email.hashCode;
}
