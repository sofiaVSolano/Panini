import 'package:sqflite/sqflite.dart';
import '../../core/constants/app_constants.dart';
import '../../core/database/database_helper.dart';
import '../models/intercambio_model.dart';
import '../models/intercambio_detalle_model.dart';

class IntercambioLocalDataSource {
  final DatabaseHelper databaseHelper;

  IntercambioLocalDataSource(this.databaseHelper);

  Future<int> createIntercambio(IntercambioModel intercambio) async {
    final db = await databaseHelper.database;
    return await db.insert(
      AppConstants.tblIntercambios,
      intercambio.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> addIntercambioDetalle(IntercambioDetalleModel detalle) async {
    final db = await databaseHelper.database;
    await db.insert(
      AppConstants.tblIntercambioDetalle,
      detalle.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<IntercambioModel?> getIntercambioById(int id) async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      AppConstants.tblIntercambios,
      where: '${AppConstants.colIntercambioId} = ?',
      whereArgs: [id],
    );

    if (maps.isEmpty) return null;
    return IntercambioModel.fromJson(maps.first);
  }

  Future<List<IntercambioModel>> getIntercambiosByUsuario(int usuarioId) async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      AppConstants.tblIntercambios,
      where:
          '${AppConstants.colIntercambioSolicitanteId} = ? OR ${AppConstants.colIntercambioReceptorId} = ?',
      whereArgs: [usuarioId, usuarioId],
      orderBy: '${AppConstants.colIntercambioFechaPropuesta} DESC',
    );
    return List.generate(
      maps.length,
      (i) => IntercambioModel.fromJson(maps[i]),
    );
  }

  Future<List<IntercambioModel>> getIntercambiosByEstado(int usuarioId, String estado) async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      AppConstants.tblIntercambios,
      where:
          '(${AppConstants.colIntercambioSolicitanteId} = ? OR ${AppConstants.colIntercambioReceptorId} = ?) AND ${AppConstants.colIntercambioEstado} = ?',
      whereArgs: [usuarioId, usuarioId, estado],
      orderBy: '${AppConstants.colIntercambioFechaPropuesta} DESC',
    );
    return List.generate(
      maps.length,
      (i) => IntercambioModel.fromJson(maps[i]),
    );
  }

  Future<void> updateIntercambioEstado(int id, String estado, {String? fechaConfirmacion}) async {
    final db = await databaseHelper.database;
    final updateMap = {'${AppConstants.colIntercambioEstado}': estado};
    if (fechaConfirmacion != null) {
      updateMap['${AppConstants.colIntercambioFechaConfirmacion}'] = fechaConfirmacion;
    }
    await db.update(
      AppConstants.tblIntercambios,
      updateMap,
      where: '${AppConstants.colIntercambioId} = ?',
      whereArgs: [id],
    );
  }

  Future<List<IntercambioDetalleModel>> getIntercambioDetalles(int intercambioId) async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      AppConstants.tblIntercambioDetalle,
      where: '${AppConstants.colIntercambioDetalleIntercambioId} = ?',
      whereArgs: [intercambioId],
    );
    return List.generate(
      maps.length,
      (i) => IntercambioDetalleModel.fromJson(maps[i]),
    );
  }

  Future<int> getCompletedTradesCount(int usuarioId) async {
    final db = await databaseHelper.database;
    final result = await db.rawQuery(
      'SELECT COUNT(*) as count FROM ${AppConstants.tblIntercambios} WHERE (${AppConstants.colIntercambioSolicitanteId} = ? OR ${AppConstants.colIntercambioReceptorId} = ?) AND ${AppConstants.colIntercambioEstado} = ?',
      [usuarioId, usuarioId, AppConstants.tradeStatusCompleted],
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<List<IntercambioModel>> getAllIntercambios() async {
    final db = await databaseHelper.database;
    final maps = await db.query(AppConstants.tblIntercambios);
    return List.generate(
      maps.length,
      (i) => IntercambioModel.fromJson(maps[i]),
    );
  }
}
