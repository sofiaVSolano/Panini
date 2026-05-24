class ColeccionUsuario {
  final int id;
  final int usuarioId;
  final String laminaId;
  final int cantidad;
  final String fechaAgregada;

  ColeccionUsuario({
    required this.id,
    required this.usuarioId,
    required this.laminaId,
    required this.cantidad,
    required this.fechaAgregada,
  });

  factory ColeccionUsuario.fromMap(Map<String, dynamic> map) {
    return ColeccionUsuario(
      id: map['id'] as int,
      usuarioId: map['usuario_id'] as int,
      laminaId: map['lamina_id'] as String,
      cantidad: map['cantidad'] as int,
      fechaAgregada: map['fecha_agregada'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'usuario_id': usuarioId,
      'lamina_id': laminaId,
      'cantidad': cantidad,
      'fecha_agregada': fechaAgregada,
    };
  }

  ColeccionUsuario copyWith({
    int? id,
    int? usuarioId,
    String? laminaId,
    int? cantidad,
    String? fechaAgregada,
  }) {
    return ColeccionUsuario(
      id: id ?? this.id,
      usuarioId: usuarioId ?? this.usuarioId,
      laminaId: laminaId ?? this.laminaId,
      cantidad: cantidad ?? this.cantidad,
      fechaAgregada: fechaAgregada ?? this.fechaAgregada,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ColeccionUsuario &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
