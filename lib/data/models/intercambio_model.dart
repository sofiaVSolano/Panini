import '../../domain/entities/intercambio.dart';

class IntercambioModel extends Intercambio {
  IntercambioModel({
    required super.id,
    required super.usuarioSolicitanteId,
    required super.usuarioReceptorId,
    required super.estado,
    required super.tipo,
    super.puntoEncuentro,
    required super.fechaPropuesta,
    super.fechaConfirmacion,
  });

  factory IntercambioModel.fromJson(Map<String, dynamic> json) {
    return IntercambioModel(
      id: json['id'] as int,
      usuarioSolicitanteId: json['usuario_solicitante_id'] as int,
      usuarioReceptorId: json['usuario_receptor_id'] as int,
      estado: json['estado'] as String,
      tipo: json['tipo'] as String,
      puntoEncuentro: json['punto_encuentro'] as String?,
      fechaPropuesta: json['fecha_propuesta'] as String,
      fechaConfirmacion: json['fecha_confirmacion'] as String?,
    );
  }

  factory IntercambioModel.fromEntity(Intercambio intercambio) {
    return IntercambioModel(
      id: intercambio.id,
      usuarioSolicitanteId: intercambio.usuarioSolicitanteId,
      usuarioReceptorId: intercambio.usuarioReceptorId,
      estado: intercambio.estado,
      tipo: intercambio.tipo,
      puntoEncuentro: intercambio.puntoEncuentro,
      fechaPropuesta: intercambio.fechaPropuesta,
      fechaConfirmacion: intercambio.fechaConfirmacion,
    );
  }

  Map<String, dynamic> toJson() {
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
}
