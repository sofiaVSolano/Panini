import 'package:sqflite/sqflite.dart';
import '../../core/constants/app_constants.dart';
import '../../core/database/database_helper.dart';
import '../models/coleccion_usuario_model.dart';

class ColeccionUsuarioLocalDataSource {
  final DatabaseHelper databaseHelper;

  ColeccionUsuarioLocalDataSource(this.databaseHelper);

  Future<void> addToCollection(ColeccionUsuarioModel coleccion) async {
    final db = await databaseHelper.database;
    await db.insert(
      AppConstants.tblColeccionUsuario,
      coleccion.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<ColeccionUsuarioModel>> getColeccionByUsuarioId(int usuarioId) async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      AppConstants.tblColeccionUsuario,
      where: '${AppConstants.colColeccionUsuarioId} = ?',
      whereArgs: [usuarioId],
    );
    return List.generate(
      maps.length,
      (i) => ColeccionUsuarioModel.fromJson(maps[i]),
    );
  }

  Future<ColeccionUsuarioModel?> getColeccionItem(int usuarioId, String laminaId) async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      AppConstants.tblColeccionUsuario,
      where: '${AppConstants.colColeccionUsuarioId} = ? AND ${AppConstants.colColeccionLaminaId} = ?',
      whereArgs: [usuarioId, laminaId],
    );

    if (maps.isEmpty) return null;
    return ColeccionUsuarioModel.fromJson(maps.first);
  }

  Future<int> getColeccionCount(int usuarioId) async {
    final db = await databaseHelper.database;
    final result = await db.rawQuery(
      'SELECT COUNT(*) as count FROM ${AppConstants.tblColeccionUsuario} WHERE ${AppConstants.colColeccionUsuarioId} = ?',
      [usuarioId],
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<int> getColeccionByGrupo(int usuarioId, String grupo) async {
    final db = await databaseHelper.database;
    final result = await db.rawQuery(
      '''SELECT COUNT(*) as count FROM ${AppConstants.tblColeccionUsuario} cu
         JOIN ${AppConstants.tblLaminas} l ON cu.${AppConstants.colColeccionLaminaId} = l.${AppConstants.colLaminaId}
         JOIN ${AppConstants.tblPaises} p ON l.${AppConstants.colLaminaIso3} = p.${AppConstants.colPaisIso3}
         WHERE cu.${AppConstants.colColeccionUsuarioId} = ? AND p.${AppConstants.colPaisGrupo} = ?''',
      [usuarioId, grupo],
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<int> getColeccionByIso3(int usuarioId, String iso3) async {
    final db = await databaseHelper.database;
    final result = await db.rawQuery(
      '''SELECT COUNT(*) as count FROM ${AppConstants.tblColeccionUsuario} cu
         JOIN ${AppConstants.tblLaminas} l ON cu.${AppConstants.colColeccionLaminaId} = l.${AppConstants.colLaminaId}
         WHERE cu.${AppConstants.colColeccionUsuarioId} = ? AND l.${AppConstants.colLaminaIso3} = ?''',
      [usuarioId, iso3],
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<void> incrementQuantity(int usuarioId, String laminaId) async {
    final db = await databaseHelper.database;
    final current = await getColeccionItem(usuarioId, laminaId);
    if (current != null) {
      await db.update(
        AppConstants.tblColeccionUsuario,
        {'${AppConstants.colColeccionCantidad}': current.cantidad + 1},
        where: '${AppConstants.colColeccionId} = ?',
        whereArgs: [current.id],
      );
    }
  }

  Future<void> removeFromCollection(int id) async {
    final db = await databaseHelper.database;
    await db.delete(
      AppConstants.tblColeccionUsuario,
      where: '${AppConstants.colColeccionId} = ?',
      whereArgs: [id],
    );
  }

  Future<int> getDuplicatesCount(int usuarioId) async {
    final db = await databaseHelper.database;
    final result = await db.rawQuery(
      'SELECT SUM(${AppConstants.colColeccionCantidad}) as count FROM ${AppConstants.tblColeccionUsuario} WHERE ${AppConstants.colColeccionUsuarioId} = ? AND ${AppConstants.colColeccionCantidad} > 1',
      [usuarioId],
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<List<ColeccionUsuarioModel>> getDuplicates(int usuarioId) async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      AppConstants.tblColeccionUsuario,
      where: '${AppConstants.colColeccionUsuarioId} = ? AND ${AppConstants.colColeccionCantidad} > 1',
      whereArgs: [usuarioId],
    );
    return List.generate(
      maps.length,
      (i) => ColeccionUsuarioModel.fromJson(maps[i]),
    );
  }
}
