import '../../domain/entities/coleccion_usuario.dart';

class ColeccionUsuarioModel extends ColeccionUsuario {
  ColeccionUsuarioModel({
    required super.id,
    required super.usuarioId,
    required super.laminaId,
    required super.cantidad,
    required super.fechaAgregada,
  });

  factory ColeccionUsuarioModel.fromJson(Map<String, dynamic> json) {
    return ColeccionUsuarioModel(
      id: json['id'] as int,
      usuarioId: json['usuario_id'] as int,
      laminaId: json['lamina_id'] as String,
      cantidad: json['cantidad'] as int,
      fechaAgregada: json['fecha_agregada'] as String,
    );
  }

  factory ColeccionUsuarioModel.fromEntity(ColeccionUsuario coleccion) {
    return ColeccionUsuarioModel(
      id: coleccion.id,
      usuarioId: coleccion.usuarioId,
      laminaId: coleccion.laminaId,
      cantidad: coleccion.cantidad,
      fechaAgregada: coleccion.fechaAgregada,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'usuario_id': usuarioId,
      'lamina_id': laminaId,
      'cantidad': cantidad,
      'fecha_agregada': fechaAgregada,
    };
  }
}
