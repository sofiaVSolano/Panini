class IntercambioDetalle {
  final int id;
  final int intercambioId;
  final int usuarioId;
  final String laminaId;
  final String direccion;

  IntercambioDetalle({
    required this.id,
    required this.intercambioId,
    required this.usuarioId,
    required this.laminaId,
    required this.direccion,
  });

  factory IntercambioDetalle.fromMap(Map<String, dynamic> map) {
    return IntercambioDetalle(
      id: map['id'] as int,
      intercambioId: map['intercambio_id'] as int,
      usuarioId: map['usuario_id'] as int,
      laminaId: map['lamina_id'] as String,
      direccion: map['direccion'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'intercambio_id': intercambioId,
      'usuario_id': usuarioId,
      'lamina_id': laminaId,
      'direccion': direccion,
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is IntercambioDetalle &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
