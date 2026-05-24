import '../../core/constants/app_constants.dart';
import '../../core/database/database_helper.dart';
import '../models/lamina_model.dart';

class LaminaLocalDataSource {
  final DatabaseHelper databaseHelper;

  LaminaLocalDataSource(this.databaseHelper);

  Future<List<LaminaModel>> getLaminasByIso3(String iso3) async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      AppConstants.tblLaminas,
      where: '${AppConstants.colLaminaIso3} = ?',
      whereArgs: [iso3],
      orderBy: '${AppConstants.colLaminaPosicion} ASC',
    );
    return List.generate(
      maps.length,
      (i) => LaminaModel.fromJson(maps[i]),
    );
  }

  Future<LaminaModel?> getLaminaById(String id) async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      AppConstants.tblLaminas,
      where: '${AppConstants.colLaminaId} = ?',
      whereArgs: [id],
    );

    if (maps.isEmpty) return null;
    return LaminaModel.fromJson(maps.first);
  }

  Future<List<LaminaModel>> getAllLaminas() async {
    final db = await databaseHelper.database;
    final maps = await db.query(AppConstants.tblLaminas);
    return List.generate(
      maps.length,
      (i) => LaminaModel.fromJson(maps[i]),
    );
  }

  Future<List<LaminaModel>> getEspecialLaminas() async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      AppConstants.tblLaminas,
      where: '${AppConstants.colLaminaEsEspecial} = ?',
      whereArgs: [1],
    );
    return List.generate(
      maps.length,
      (i) => LaminaModel.fromJson(maps[i]),
    );
  }

  Future<List<LaminaModel>> searchLaminas(String query) async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      AppConstants.tblLaminas,
      where: '${AppConstants.colLaminaNombre} LIKE ? OR ${AppConstants.colLaminaEquipo} LIKE ?',
      whereArgs: ['%$query%', '%$query%'],
    );
    return List.generate(
      maps.length,
      (i) => LaminaModel.fromJson(maps[i]),
    );
  }
}
