import 'package:panini_dam/core/utils/utils.dart';
import '../../core/constants/app_constants.dart';
import '../../domain/entities/intercambio.dart';
import '../../domain/entities/intercambio_detalle.dart';
import '../datasources/intercambio_local_datasource.dart';
import '../models/intercambio_model.dart';
import '../models/intercambio_detalle_model.dart';

class IntercambioRepository {
  final IntercambioLocalDataSource localDataSource;

  IntercambioRepository(this.localDataSource);

  Future<int> createTrade({
    required int usuarioSolicitanteId,
    required int usuarioReceptorId,
    required String tipo,
    String? puntoEncuentro,
    required List<String> ofreceLaminaIds,
    required List<String> pideLaminaIds,
  }) async {
    try {
      final intercambio = IntercambioModel(
        id: 0,
        usuarioSolicitanteId: usuarioSolicitanteId,
        usuarioReceptorId: usuarioReceptorId,
        estado: AppConstants.tradeStatusPending,
        tipo: tipo,
        puntoEncuentro: puntoEncuentro,
        fechaPropuesta: DateTimeUtil.getCurrentIso8601(),
      );

      final intercambioId = await localDataSource.createIntercambio(intercambio);

      for (var laminaId in ofreceLaminaIds) {
        final detalle = IntercambioDetalleModel(
          id: 0,
          intercambioId: intercambioId,
          usuarioId: usuarioSolicitanteId,
          laminaId: laminaId,
          direccion: AppConstants.tradeDirectionOffers,
        );
        await localDataSource.addIntercambioDetalle(detalle);
      }

      for (var laminaId in pideLaminaIds) {
        final detalle = IntercambioDetalleModel(
          id: 0,
          intercambioId: intercambioId,
          usuarioId: usuarioReceptorId,
          laminaId: laminaId,
          direccion: AppConstants.tradeDirectionWants,
        );
        await localDataSource.addIntercambioDetalle(detalle);
      }

      return intercambioId;
    } catch (e) {
      rethrow;
    }
  }

  Future<Intercambio?> getIntercambioById(int id) async {
    try {
      return await localDataSource.getIntercambioById(id);
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Intercambio>> getIntercambiosByUsuario(int usuarioId) async {
    try {
      return await localDataSource.getIntercambiosByUsuario(usuarioId);
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Intercambio>> getIntercambiosByEstado(int usuarioId, String estado) async {
    try {
      return await localDataSource.getIntercambiosByEstado(usuarioId, estado);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> acceptTrade(int intercambioId) async {
    try {
      await localDataSource.updateIntercambioEstado(
        intercambioId,
        AppConstants.tradeStatusAccepted,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<void> rejectTrade(int intercambioId) async {
    try {
      await localDataSource.updateIntercambioEstado(
        intercambioId,
        AppConstants.tradeStatusRejected,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<void> completeTrade(int intercambioId) async {
    try {
      await localDataSource.updateIntercambioEstado(
        intercambioId,
        AppConstants.tradeStatusCompleted,
        fechaConfirmacion: DateTimeUtil.getCurrentIso8601(),
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<List<IntercambioDetalle>> getIntercambioDetalles(int intercambioId) async {
    try {
      return await localDataSource.getIntercambioDetalles(intercambioId);
    } catch (e) {
      rethrow;
    }
  }

  Future<int> getCompletedTradesCount(int usuarioId) async {
    try {
      return await localDataSource.getCompletedTradesCount(usuarioId);
    } catch (e) {
      rethrow;
    }
  }
}
