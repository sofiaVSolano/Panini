import 'package:sqflite/sqflite.dart';
import '../../core/constants/app_constants.dart';
import '../../core/database/database_helper.dart';
import '../models/usuario_model.dart';

class UsuarioLocalDataSource {
  final DatabaseHelper databaseHelper;

  UsuarioLocalDataSource(this.databaseHelper);

  Future<void> createUsuario(UsuarioModel usuario) async {
    final db = await databaseHelper.database;
    await db.insert(
      AppConstants.tblUsuarios,
      usuario.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<UsuarioModel?> getUsuarioByEmail(String email) async {
    final db = await databaseHelper.database;
    final normalizedEmail = email.trim().toLowerCase();
    final maps = await db.query(
      AppConstants.tblUsuarios,
      where: 'LOWER(${AppConstants.colUsuarioEmail}) = ?',
      whereArgs: [normalizedEmail],
    );

    if (maps.isEmpty) return null;
    return UsuarioModel.fromJson(maps.first);
  }

  Future<UsuarioModel?> getUsuarioById(int id) async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      AppConstants.tblUsuarios,
      where: '${AppConstants.colUsuarioId} = ?',
      whereArgs: [id],
    );

    if (maps.isEmpty) return null;
    return UsuarioModel.fromJson(maps.first);
  }

  Future<List<UsuarioModel>> getAllUsuarios() async {
    final db = await databaseHelper.database;
    final maps = await db.query(AppConstants.tblUsuarios);
    return List.generate(
      maps.length,
      (i) => UsuarioModel.fromJson(maps[i]),
    );
  }

  Future<void> updateUsuario(UsuarioModel usuario) async {
    final db = await databaseHelper.database;
    await db.update(
      AppConstants.tblUsuarios,
      usuario.toJson(),
      where: '${AppConstants.colUsuarioId} = ?',
      whereArgs: [usuario.id],
    );
  }

  Future<void> deleteUsuario(int id) async {
    final db = await databaseHelper.database;
    await db.delete(
      AppConstants.tblUsuarios,
      where: '${AppConstants.colUsuarioId} = ?',
      whereArgs: [id],
    );
  }
}
