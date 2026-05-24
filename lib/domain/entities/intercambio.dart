class Intercambio {
  final int id;
  final int usuarioSolicitanteId;
  final int usuarioReceptorId;
  final String estado;
  final String tipo;
  final String? puntoEncuentro;
  final String fechaPropuesta;
  final String? fechaConfirmacion;

  Intercambio({
    required this.id,
    required this.usuarioSolicitanteId,
    required this.usuarioReceptorId,
    required this.estado,
    required this.tipo,
    this.puntoEncuentro,
    required this.fechaPropuesta,
    this.fechaConfirmacion,
  });

  factory Intercambio.fromMap(Map<String, dynamic> map) {
    return Intercambio(
      id: map['id'] as int,
      usuarioSolicitanteId: map['usuario_solicitante_id'] as int,
      usuarioReceptorId: map['usuario_receptor_id'] as int,
      estado: map['estado'] as String,
      tipo: map['tipo'] as String,
      puntoEncuentro: map['punto_encuentro'] as String?,
      fechaPropuesta: map['fecha_propuesta'] as String,
      fechaConfirmacion: map['fecha_confirmacion'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'usuario_solicitante_id': usuarioSolicitanteId,
      'usuario_receptor_id': usuarioReceptorId,
      'estado': estado,
      'tipo': tipo,
      'punto_encuentro': puntoEncuentro,
      'fecha_propuesta': fechaPropuesta,
      'fecha_confirmacion': fechaConfirmacion,
    };
  }

  Intercambio copyWith({
    int? id,
    int? usuarioSolicitanteId,
    int? usuarioReceptorId,
    String? estado,
    String? tipo,
    String? puntoEncuentro,
    String? fechaPropuesta,
    String? fechaConfirmacion,
  }) {
    return Intercambio(
      id: id ?? this.id,
      usuarioSolicitanteId: usuarioSolicitanteId ?? this.usuarioSolicitanteId,
      usuarioReceptorId: usuarioReceptorId ?? this.usuarioReceptorId,
      estado: estado ?? this.estado,
      tipo: tipo ?? this.tipo,
      puntoEncuentro: puntoEncuentro ?? this.puntoEncuentro,
      fechaPropuesta: fechaPropuesta ?? this.fechaPropuesta,
      fechaConfirmacion: fechaConfirmacion ?? this.fechaConfirmacion,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Intercambio &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
