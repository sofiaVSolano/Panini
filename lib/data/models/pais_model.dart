import '../../domain/entities/pais.dart';

class PaisModel extends Pais {
  PaisModel({
    required super.iso3,
    required super.pais,
    required super.grupo,
  });

  factory PaisModel.fromJson(Map<String, dynamic> json) {
    return PaisModel(
      iso3: json['iso3'] as String,
      pais: json['pais'] as String,
      grupo: json['grupo'] as String,
    );
  }

  factory PaisModel.fromEntity(Pais pais) {
    return PaisModel(
      iso3: pais.iso3,
      pais: pais.pais,
      grupo: pais.grupo,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'iso3': iso3,
      'pais': pais,
      'grupo': grupo,
    };
  }
}
