class Pais {
  final String iso3;
  final String pais;
  final String grupo;

  Pais({
    required this.iso3,
    required this.pais,
    required this.grupo,
  });

  factory Pais.fromMap(Map<String, dynamic> map) {
    return Pais(
      iso3: map['iso3'] as String,
      pais: map['pais'] as String,
      grupo: map['grupo'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'iso3': iso3,
      'pais': pais,
      'grupo': grupo,
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Pais &&
          runtimeType == other.runtimeType &&
          iso3 == other.iso3;

  @override
  int get hashCode => iso3.hashCode;
}
