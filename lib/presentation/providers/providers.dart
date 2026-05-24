import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/database/database_helper.dart';
import '../../data/datasources/usuario_local_datasource.dart';
import '../../data/datasources/pais_local_datasource.dart';
import '../../data/datasources/lamina_local_datasource.dart';
import '../../data/datasources/coleccion_usuario_local_datasource.dart';
import '../../data/datasources/intercambio_local_datasource.dart';
import '../../data/repositories/usuario_repository.dart';
import '../../data/repositories/pais_repository.dart';
import '../../data/repositories/lamina_repository.dart';
import '../../data/repositories/coleccion_usuario_repository.dart';
import '../../data/repositories/intercambio_repository.dart';
import '../../domain/entities/usuario.dart';
import '../../domain/entities/coleccion_usuario.dart';
import '../../domain/entities/pais.dart';
import '../../domain/entities/lamina.dart';
import '../../domain/entities/intercambio.dart';

// Database
final databaseHelperProvider = Provider((ref) => DatabaseHelper());

// Datasources
final usuarioDataSourceProvider = Provider((ref) {
  final db = ref.watch(databaseHelperProvider);
  return UsuarioLocalDataSource(db);
});

final paisDataSourceProvider = Provider((ref) {
  final db = ref.watch(databaseHelperProvider);
  return PaisLocalDataSource(db);
});

final laminaDataSourceProvider = Provider((ref) {
  final db = ref.watch(databaseHelperProvider);
  return LaminaLocalDataSource(db);
});

final coleccionDataSourceProvider = Provider((ref) {
  final db = ref.watch(databaseHelperProvider);
  return ColeccionUsuarioLocalDataSource(db);
});

final intercambioDataSourceProvider = Provider((ref) {
  final db = ref.watch(databaseHelperProvider);
  return IntercambioLocalDataSource(db);
});

// Repositories
final usuarioRepositoryProvider = Provider((ref) {
  final dataSource = ref.watch(usuarioDataSourceProvider);
  return UsuarioRepository(dataSource);
});

final paisRepositoryProvider = Provider((ref) {
  final dataSource = ref.watch(paisDataSourceProvider);
  return PaisRepository(dataSource);
});

final laminaRepositoryProvider = Provider((ref) {
  final dataSource = ref.watch(laminaDataSourceProvider);
  return LaminaRepository(dataSource);
});

final coleccionRepositoryProvider = Provider((ref) {
  final dataSource = ref.watch(coleccionDataSourceProvider);
  return ColeccionUsuarioRepository(dataSource);
});

final intercambioRepositoryProvider = Provider((ref) {
  final dataSource = ref.watch(intercambioDataSourceProvider);
  return IntercambioRepository(dataSource);
});

final allPaisesProvider = FutureProvider<List<Pais>>((ref) async {
  return ref.read(paisRepositoryProvider).getAllPaises();
});

final allUsuariosProvider = FutureProvider<List<Usuario>>((ref) async {
  return ref.read(usuarioRepositoryProvider).getAllUsuarios();
});

final collectionByUsuarioProvider =
    FutureProvider.family<List<ColeccionUsuario>, int>((ref, usuarioId) async {
  return ref.read(coleccionRepositoryProvider).getColeccionByUsuarioId(usuarioId);
});

final tradesByEstadoProvider =
    FutureProvider.family<List<Intercambio>, (int, String)>((ref, params) async {
  return ref
      .read(intercambioRepositoryProvider)
      .getIntercambiosByEstado(params.$1, params.$2);
});

final albumGroupsProvider = FutureProvider<List<String>>((ref) async {
  return ref.read(paisRepositoryProvider).getAllGrupos();
});

final countriesByGroupProvider = FutureProvider.family<List<Pais>, String>(
  (ref, grupo) async {
    return ref.read(paisRepositoryProvider).getPaisesByGrupo(grupo);
  },
);

final laminasByIso3Provider = FutureProvider.family<List<Lamina>, String>(
  (ref, iso3) async {
    return ref.read(laminaRepositoryProvider).getLaminasByIso3(iso3);
  },
);

final collectionByIso3Provider = FutureProvider.family<int, (int, String)>(
  (ref, params) async {
    return ref.read(coleccionRepositoryProvider).getColeccionByIso3(params.$1, params.$2);
  },
);
