import '../../domain/entities/lamina.dart';
import '../datasources/lamina_local_datasource.dart';

class LaminaRepository {
  final LaminaLocalDataSource localDataSource;

  LaminaRepository(this.localDataSource);

  Future<List<Lamina>> getLaminasByIso3(String iso3) async {
    try {
      return await localDataSource.getLaminasByIso3(iso3);
    } catch (e) {
      rethrow;
    }
  }

  Future<Lamina?> getLaminaById(String id) async {
    try {
      return await localDataSource.getLaminaById(id);
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Lamina>> getAllLaminas() async {
    try {
      return await localDataSource.getAllLaminas();
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Lamina>> getEspecialLaminas() async {
    try {
      return await localDataSource.getEspecialLaminas();
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Lamina>> searchLaminas(String query) async {
    try {
      return await localDataSource.searchLaminas(query);
    } catch (e) {
      rethrow;
    }
  }
}
