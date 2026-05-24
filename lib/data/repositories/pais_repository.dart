import '../../domain/entities/pais.dart';
import '../datasources/pais_local_datasource.dart';

class PaisRepository {
  final PaisLocalDataSource localDataSource;

  PaisRepository(this.localDataSource);

  Future<List<Pais>> getAllPaises() async {
    try {
      return await localDataSource.getAllPaises();
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Pais>> getPaisesByGrupo(String grupo) async {
    try {
      return await localDataSource.getPaisesByGrupo(grupo);
    } catch (e) {
      rethrow;
    }
  }

  Future<Pais?> getPaisByIso3(String iso3) async {
    try {
      return await localDataSource.getPaisByIso3(iso3);
    } catch (e) {
      rethrow;
    }
  }

  Future<List<String>> getAllGrupos() async {
    try {
      return await localDataSource.getAllGrupos();
    } catch (e) {
      rethrow;
    }
  }
}
