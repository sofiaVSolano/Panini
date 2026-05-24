class Lamina {
  final String id;
  final String nombreSticker;
  final String? fechaNacimiento;
  final int? estaturaCm;
  final double? pesoKg;
  final String? equipoActual;
  final bool esEspecial;
  final String? fotoUrl;
  final String iso3;
  final int posicion;

  Lamina({
    required this.id,
    required this.nombreSticker,
    this.fechaNacimiento,
    this.estaturaCm,
    this.pesoKg,
    this.equipoActual,
    required this.esEspecial,
    this.fotoUrl,
    required this.iso3,
    required this.posicion,
  });

  factory Lamina.fromMap(Map<String, dynamic> map) {
    return Lamina(
      id: map['id'] as String,
      nombreSticker: map['nombre_sticker'] as String,
      fechaNacimiento: map['fecha_nacimiento'] as String?,
      estaturaCm: map['estatura_cm'] as int?,
      pesoKg: (map['peso_kg'] as num?)?.toDouble(),
      equipoActual: map['equipo_actual'] as String?,
      esEspecial: (map['es_especial'] as int?) == 1,
      fotoUrl: map['foto_url'] as String?,
      iso3: map['iso3'] as String,
      posicion: map['posicion'] as int,
    );
  }

  Map<String, dynamic> toMap() {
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

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Lamina &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
