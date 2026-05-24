import '../../domain/entities/lamina.dart';

class LaminaModel extends Lamina {
  LaminaModel({
    required super.id,
    required super.nombreSticker,
    super.fechaNacimiento,
    super.estaturaCm,
    super.pesoKg,
    super.equipoActual,
    required super.esEspecial,
    super.fotoUrl,
    required super.iso3,
    required super.posicion,
  });

  factory LaminaModel.fromJson(Map<String, dynamic> json) {
    return LaminaModel(
      id: json['id'] as String,
      nombreSticker: json['nombre_sticker'] as String,
      fechaNacimiento: json['fecha_nacimiento'] as String?,
      estaturaCm: json['estatura_cm'] as int?,
      pesoKg: (json['peso_kg'] as num?)?.toDouble(),
      equipoActual: json['equipo_actual'] as String?,
      esEspecial: (json['es_especial'] as int?) == 1,
      fotoUrl: json['foto_url'] as String?,
      iso3: json['iso3'] as String,
      posicion: json['posicion'] as int,
    );
  }

  factory LaminaModel.fromEntity(Lamina lamina) {
    return LaminaModel(
      id: lamina.id,
      nombreSticker: lamina.nombreSticker,
      fechaNacimiento: lamina.fechaNacimiento,
      estaturaCm: lamina.estaturaCm,
      pesoKg: lamina.pesoKg,
      equipoActual: lamina.equipoActual,
      esEspecial: lamina.esEspecial,
      fotoUrl: lamina.fotoUrl,
      iso3: lamina.iso3,
      posicion: lamina.posicion,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre_sticker': nombreSticker,
      'fecha_nacimiento': fechaNacimiento,
      'estatura_cm': estaturaCm,
      'peso_kg': pesoKg,
      'equipo_actual': equipoActual,
      'es_especial': esEspecial ? 1 : 0,
      'foto_url': fotoUrl,
      'iso3': iso3,
      'posicion': posicion,
    };
  }
}
