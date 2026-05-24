import '../../domain/entities/intercambio_detalle.dart';

class IntercambioDetalleModel extends IntercambioDetalle {
  IntercambioDetalleModel({
    required super.id,
    required super.intercambioId,
    required super.usuarioId,
    required super.laminaId,
    required super.direccion,
  });

  factory IntercambioDetalleModel.fromJson(Map<String, dynamic> json) {
    return IntercambioDetalleModel(
      id: json['id'] as int,
      intercambioId: json['intercambio_id'] as int,
      usuarioId: json['usuario_id'] as int,
      laminaId: json['lamina_id'] as String,
      direccion: json['direccion'] as String,
    );
  }

  factory IntercambioDetalleModel.fromEntity(IntercambioDetalle detalle) {
    return IntercambioDetalleModel(
      id: detalle.id,
      intercambioId: detalle.intercambioId,
      usuarioId: detalle.usuarioId,
      laminaId: detalle.laminaId,
      direccion: detalle.direccion,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'intercambio_id': intercambioId,
      'usuario_id': usuarioId,
      'lamina_id': laminaId,
      'direccion': direccion,
    };
  }
}
