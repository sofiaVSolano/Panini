import 'package:panini_dam/core/utils/utils.dart';
import '../../domain/entities/coleccion_usuario.dart';
import '../datasources/coleccion_usuario_local_datasource.dart';
import '../models/coleccion_usuario_model.dart';

class ColeccionUsuarioRepository {
  final ColeccionUsuarioLocalDataSource localDataSource;

  ColeccionUsuarioRepository(this.localDataSource);

  Future<void> addToCollection(int usuarioId, String laminaId) async {
    try {
      final existing = await localDataSource.getColeccionItem(usuarioId, laminaId);
      
      if (existing != null) {
        await localDataSource.incrementQuantity(usuarioId, laminaId);
      } else {
        final coleccion = ColeccionUsuarioModel(
          id: 0,
          usuarioId: usuarioId,
          laminaId: laminaId,
          cantidad: 1,
          fechaAgregada: DateTimeUtil.getCurrentIso8601(),
        );
        await localDataSource.addToCollection(coleccion);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<List<ColeccionUsuario>> getColeccionByUsuarioId(int usuarioId) async {
    try {
      return await localDataSource.getColeccionByUsuarioId(usuarioId);
    } catch (e) {
      rethrow;
    }
  }

  Future<ColeccionUsuario?> getColeccionItem(int usuarioId, String laminaId) async {
    try {
      return await localDataSource.getColeccionItem(usuarioId, laminaId);
    } catch (e) {
      rethrow;
    }
  }

  Future<int> getColeccionCount(int usuarioId) async {
    try {
      return await localDataSource.getColeccionCount(usuarioId);
    } catch (e) {
      rethrow;
    }
  }

  Future<int> getColeccionByGrupo(int usuarioId, String grupo) async {
    try {
      return await localDataSource.getColeccionByGrupo(usuarioId, grupo);
    } catch (e) {
      rethrow;
    }
  }

  Future<int> getColeccionByIso3(int usuarioId, String iso3) async {
    try {
      return await localDataSource.getColeccionByIso3(usuarioId, iso3);
    } catch (e) {
      rethrow;
    }
  }

  Future<int> getDuplicatesCount(int usuarioId) async {
    try {
      return await localDataSource.getDuplicatesCount(usuarioId);
    } catch (e) {
      rethrow;
    }
  }

  Future<List<ColeccionUsuario>> getDuplicates(int usuarioId) async {
    try {
      return await localDataSource.getDuplicates(usuarioId);
    } catch (e) {
      rethrow;
    }
  }

  Future<double> getCompletionPercentage(int usuarioId) async {
    try {
      final count = await getColeccionCount(usuarioId);
      return NumberUtil.calculatePercentage(count, 960);
    } catch (e) {
      rethrow;
    }
  }
}
