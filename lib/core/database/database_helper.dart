import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import '../constants/app_constants.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();

  factory DatabaseHelper() {
    return _instance;
  }

  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final documentsDirectory = await getApplicationDocumentsDirectory();
    final path = join(documentsDirectory.path, AppConstants.databaseName);

    return await openDatabase(
      path,
      version: AppConstants.databaseVersion,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await _createTables(db);
    await _seedData(db);
  }

  Future<void> _createTables(Database db) async {
    // Paises table
    await db.execute('''
      CREATE TABLE IF NOT EXISTS ${AppConstants.tblPaises} (
        ${AppConstants.colPaisIso3} TEXT PRIMARY KEY,
        ${AppConstants.colPaisPais} TEXT NOT NULL,
        ${AppConstants.colPaisGrupo} TEXT NOT NULL
      )
    ''');

    // Laminas table
    await db.execute('''
      CREATE TABLE IF NOT EXISTS ${AppConstants.tblLaminas} (
        ${AppConstants.colLaminaId} TEXT PRIMARY KEY,
        ${AppConstants.colLaminaNombre} TEXT NOT NULL,
        ${AppConstants.colLaminaFechaNacimiento} TEXT,
        ${AppConstants.colLaminaEstatura} INTEGER,
        ${AppConstants.colLaminaPeso} REAL,
        ${AppConstants.colLaminaEquipo} TEXT,
        ${AppConstants.colLaminaEsEspecial} BOOLEAN DEFAULT 0,
        ${AppConstants.colLaminaFotoUrl} TEXT,
        ${AppConstants.colLaminaIso3} TEXT NOT NULL,
        ${AppConstants.colLaminaPosicion} INTEGER NOT NULL,
        FOREIGN KEY (${AppConstants.colLaminaIso3}) REFERENCES ${AppConstants.tblPaises}(${AppConstants.colPaisIso3})
      )
    ''');

    // Usuarios table
    await db.execute('''
      CREATE TABLE IF NOT EXISTS ${AppConstants.tblUsuarios} (
        ${AppConstants.colUsuarioId} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${AppConstants.colUsuarioNombre} TEXT NOT NULL,
        ${AppConstants.colUsuarioEmail} TEXT UNIQUE NOT NULL,
        ${AppConstants.colUsuarioPasswordHash} TEXT NOT NULL,
        ${AppConstants.colUsuarioFechaRegistro} TEXT NOT NULL
      )
    ''');

    // Coleccion Usuario table
    await db.execute('''
      CREATE TABLE IF NOT EXISTS ${AppConstants.tblColeccionUsuario} (
        ${AppConstants.colColeccionId} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${AppConstants.colColeccionUsuarioId} INTEGER NOT NULL,
        ${AppConstants.colColeccionLaminaId} TEXT NOT NULL,
        ${AppConstants.colColeccionCantidad} INTEGER DEFAULT 1,
        ${AppConstants.colColeccionFechaAgregada} TEXT NOT NULL,
        FOREIGN KEY (${AppConstants.colColeccionUsuarioId}) REFERENCES ${AppConstants.tblUsuarios}(${AppConstants.colUsuarioId}),
        FOREIGN KEY (${AppConstants.colColeccionLaminaId}) REFERENCES ${AppConstants.tblLaminas}(${AppConstants.colLaminaId}),
        UNIQUE(${AppConstants.colColeccionUsuarioId}, ${AppConstants.colColeccionLaminaId})
      )
    ''');

    // Intercambios table
    await db.execute('''
      CREATE TABLE IF NOT EXISTS ${AppConstants.tblIntercambios} (
        ${AppConstants.colIntercambioId} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${AppConstants.colIntercambioSolicitanteId} INTEGER NOT NULL,
        ${AppConstants.colIntercambioReceptorId} INTEGER NOT NULL,
        ${AppConstants.colIntercambioEstado} TEXT DEFAULT '${AppConstants.tradeStatusPending}',
        ${AppConstants.colIntercambioTipo} TEXT NOT NULL,
        ${AppConstants.colIntercambioPuntoEncuentro} TEXT,
        ${AppConstants.colIntercambioFechaPropuesta} TEXT NOT NULL,
        ${AppConstants.colIntercambioFechaConfirmacion} TEXT,
        FOREIGN KEY (${AppConstants.colIntercambioSolicitanteId}) REFERENCES ${AppConstants.tblUsuarios}(${AppConstants.colUsuarioId}),
        FOREIGN KEY (${AppConstants.colIntercambioReceptorId}) REFERENCES ${AppConstants.tblUsuarios}(${AppConstants.colUsuarioId})
      )
    ''');

    // Intercambio Detalle table
    await db.execute('''
      CREATE TABLE IF NOT EXISTS ${AppConstants.tblIntercambioDetalle} (
        ${AppConstants.colIntercambioDetalleId} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${AppConstants.colIntercambioDetalleIntercambioId} INTEGER NOT NULL,
        ${AppConstants.colIntercambioDetalleUsuarioId} INTEGER NOT NULL,
        ${AppConstants.colIntercambioDetalleLaminaId} TEXT NOT NULL,
        direccion TEXT NOT NULL,
        FOREIGN KEY (${AppConstants.colIntercambioDetalleIntercambioId}) REFERENCES ${AppConstants.tblIntercambios}(${AppConstants.colIntercambioId}),
        FOREIGN KEY (${AppConstants.colIntercambioDetalleUsuarioId}) REFERENCES ${AppConstants.tblUsuarios}(${AppConstants.colUsuarioId}),
        FOREIGN KEY (${AppConstants.colIntercambioDetalleLaminaId}) REFERENCES ${AppConstants.tblLaminas}(${AppConstants.colLaminaId})
      )
    ''');
  }

  Future<void> _seedData(Database db) async {
    await _insertCountries(db);
    await _insertStickers(db);
  }

  Future<void> _insertCountries(Database db) async {
    final countries = _getCountriesSeedData();
    for (var country in countries) {
      await db.insert(AppConstants.tblPaises, country, conflictAlgorithm: ConflictAlgorithm.ignore);
    }
  }

  Future<void> _insertStickers(Database db) async {
    final stickers = _getStickersSeedData();
    for (var sticker in stickers) {
      await db.insert(AppConstants.tblLaminas, sticker, conflictAlgorithm: ConflictAlgorithm.ignore);
    }
  }

  List<Map<String, dynamic>> _getCountriesSeedData() {
    return [
      {'iso3': 'URU', 'pais': 'Uruguay', 'grupo': 'A'},
      {'iso3': 'DNK', 'pais': 'Dinamarca', 'grupo': 'A'},
      {'iso3': 'COL', 'pais': 'Colombia', 'grupo': 'A'},
      {'iso3': 'PAR', 'pais': 'Paraguay', 'grupo': 'A'},
      {'iso3': 'ARG', 'pais': 'Argentina', 'grupo': 'B'},
      {'iso3': 'ESP', 'pais': 'España', 'grupo': 'B'},
      {'iso3': 'BRA', 'pais': 'Brasil', 'grupo': 'B'},
      {'iso3': 'SUI', 'pais': 'Suiza', 'grupo': 'B'},
      {'iso3': 'FRA', 'pais': 'Francia', 'grupo': 'C'},
      {'iso3': 'NLD', 'pais': 'Países Bajos', 'grupo': 'C'},
      {'iso3': 'SRB', 'pais': 'Serbia', 'grupo': 'C'},
      {'iso3': 'BEL', 'pais': 'Bélgica', 'grupo': 'C'},
      {'iso3': 'GBR', 'pais': 'Inglaterra', 'grupo': 'D'},
      {'iso3': 'DEU', 'pais': 'Alemania', 'grupo': 'D'},
      {'iso3': 'CHE', 'pais': 'Suiza Alt', 'grupo': 'D'},
      {'iso3': 'SVN', 'pais': 'Eslovenia', 'grupo': 'D'},
      {'iso3': 'ITA', 'pais': 'Italia', 'grupo': 'E'},
      {'iso3': 'HRV', 'pais': 'Croacia', 'grupo': 'E'},
      {'iso3': 'POL', 'pais': 'Polonia', 'grupo': 'E'},
      {'iso3': 'AUT', 'pais': 'Austria', 'grupo': 'E'},
      {'iso3': 'POR', 'pais': 'Portugal', 'grupo': 'F'},
      {'iso3': 'SWE', 'pais': 'Suecia', 'grupo': 'F'},
      {'iso3': 'SVK', 'pais': 'Eslovaquia', 'grupo': 'F'},
      {'iso3': 'ROU', 'pais': 'Rumania', 'grupo': 'F'},
      {'iso3': 'NOR', 'pais': 'Noruega', 'grupo': 'G'},
      {'iso3': 'UKR', 'pais': 'Ucrania', 'grupo': 'G'},
      {'iso3': 'ISL', 'pais': 'Islandia', 'grupo': 'G'},
      {'iso3': 'GEO', 'pais': 'Georgia', 'grupo': 'G'},
      {'iso3': 'CZE', 'pais': 'República Checa', 'grupo': 'H'},
      {'iso3': 'GRE', 'pais': 'Grecia', 'grupo': 'H'},
      {'iso3': 'HUN', 'pais': 'Hungría', 'grupo': 'H'},
      {'iso3': 'BIH', 'pais': 'Bosnia-Herzegovina', 'grupo': 'H'},
      {'iso3': 'CAN', 'pais': 'Canadá', 'grupo': 'I'},
      {'iso3': 'USA', 'pais': 'Estados Unidos', 'grupo': 'I'},
      {'iso3': 'JAM', 'pais': 'Jamaica', 'grupo': 'I'},
      {'iso3': 'CRI', 'pais': 'Costa Rica', 'grupo': 'I'},
      {'iso3': 'MEX', 'pais': 'México', 'grupo': 'J'},
      {'iso3': 'MAR', 'pais': 'Marruecos', 'grupo': 'J'},
      {'iso3': 'ALB', 'pais': 'Albania', 'grupo': 'J'},
      {'iso3': 'CUB', 'pais': 'Cuba', 'grupo': 'J'},
      {'iso3': 'AUS', 'pais': 'Australia', 'grupo': 'K'},
      {'iso3': 'JPN', 'pais': 'Japón', 'grupo': 'K'},
      {'iso3': 'TWN', 'pais': 'Taiwán', 'grupo': 'K'},
      {'iso3': 'OMA', 'pais': 'Omán', 'grupo': 'K'},
      {'iso3': 'KOR', 'pais': 'Corea del Sur', 'grupo': 'L'},
      {'iso3': 'IRN', 'pais': 'Irán', 'grupo': 'L'},
      {'iso3': 'IRQ', 'pais': 'Irak', 'grupo': 'L'},
      {'iso3': 'UZB', 'pais': 'Uzbekistán', 'grupo': 'L'},
    ];
  }

  List<Map<String, dynamic>> _getStickersSeedData() {
    final stickers = <Map<String, dynamic>>[];
    final countries = _getCountriesSeedData();
    const String dummyUrl = 'https://via.placeholder.com/200x300?text=Sticker';

    for (var country in countries) {
      final iso3 = country['iso3'] as String;
      final countryName = country['pais'] as String;

      // Position 1: Shield (ESCUDO)
      stickers.add({
        'id': '${iso3}01',
        'nombre_sticker': '$countryName - ESCUDO',
        'fecha_nacimiento': null,
        'estatura_cm': null,
        'peso_kg': null,
        'equipo_actual': countryName,
        'es_especial': 1,
        'foto_url': dummyUrl,
        'iso3': iso3,
        'posicion': 1,
      });

      // Positions 2-12: Players (11 players)
      for (int i = 2; i <= 12; i++) {
        stickers.add({
          'id': '${iso3}${i.toString().padLeft(2, '0')}',
          'nombre_sticker': 'Jugador $i - $countryName',
          'fecha_nacimiento': '1995-0${(i % 9) + 1}-0${(i % 28) + 1}',
          'estatura_cm': 170 + i,
          'peso_kg': 75.5 + i,
          'equipo_actual': 'Club $i',
          'es_especial': 0,
          'foto_url': dummyUrl,
          'iso3': iso3,
          'posicion': i,
        });
      }

      // Position 13: Team Photo (EQUIPO)
      stickers.add({
        'id': '${iso3}13',
        'nombre_sticker': '$countryName - EQUIPO',
        'fecha_nacimiento': null,
        'estatura_cm': null,
        'peso_kg': null,
        'equipo_actual': countryName,
        'es_especial': 1,
        'foto_url': dummyUrl,
        'iso3': iso3,
        'posicion': 13,
      });

      // Positions 14-20: Players (7 players)
      for (int i = 14; i <= 20; i++) {
        stickers.add({
          'id': '${iso3}${i.toString().padLeft(2, '0')}',
          'nombre_sticker': 'Jugador $i - $countryName',
          'fecha_nacimiento': '1992-${((i - 1) % 12) + 1}-${((i - 1) % 28) + 1}',
          'estatura_cm': 172 + i,
          'peso_kg': 77.5 + i,
          'equipo_actual': 'Club $i',
          'es_especial': 0,
          'foto_url': dummyUrl,
          'iso3': iso3,
          'posicion': i,
        });
      }
    }

    return stickers;
  }

  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
    }
  }
}
