import '../../core/constants/app_constants.dart';
import '../../core/database/database_helper.dart';
import '../models/pais_model.dart';

class PaisLocalDataSource {
  final DatabaseHelper databaseHelper;

  PaisLocalDataSource(this.databaseHelper);

  Future<List<PaisModel>> getAllPaises() async {
    final db = await databaseHelper.database;
    final maps = await db.query(AppConstants.tblPaises);
    return List.generate(
      maps.length,
      (i) => PaisModel.fromJson(maps[i]),
    );
  }

  Future<List<PaisModel>> getPaisesByGrupo(String grupo) async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      AppConstants.tblPaises,
      where: '${AppConstants.colPaisGrupo} = ?',
      whereArgs: [grupo],
      orderBy: '${AppConstants.colPaisPais} ASC',
    );
    return List.generate(
      maps.length,
      (i) => PaisModel.fromJson(maps[i]),
    );
  }

  Future<PaisModel?> getPaisByIso3(String iso3) async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      AppConstants.tblPaises,
      where: '${AppConstants.colPaisIso3} = ?',
      whereArgs: [iso3],
    );

    if (maps.isEmpty) return null;
    return PaisModel.fromJson(maps.first);
  }

  Future<List<String>> getAllGrupos() async {
    final db = await databaseHelper.database;
    final maps = await db.rawQuery(
      'SELECT DISTINCT ${AppConstants.colPaisGrupo} FROM ${AppConstants.tblPaises} ORDER BY ${AppConstants.colPaisGrupo} ASC',
    );
    return List.generate(
      maps.length,
      (i) => maps[i][AppConstants.colPaisGrupo] as String,
    );
  }
}
