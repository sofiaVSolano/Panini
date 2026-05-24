class AppConstants {
  static const String appName = 'Panini World Cup 2026';
  static const String databaseName = 'panini_dam.db';
  static const int databaseVersion = 1;

  // Table names
  static const String tblPaises = 'paises_mundial_2026';
  static const String tblLaminas = 'laminas_panini_2026';
  static const String tblUsuarios = 'usuarios';
  static const String tblColeccionUsuario = 'coleccion_usuario';
  static const String tblIntercambios = 'intercambios';
  static const String tblIntercambioDetalle = 'intercambio_detalle';

  // Countries table columns
  static const String colPaisIso3 = 'iso3';
  static const String colPaisPais = 'pais';
  static const String colPaisGrupo = 'grupo';

  // Stickers table columns
  static const String colLaminaId = 'id';
  static const String colLaminaNombre = 'nombre_sticker';
  static const String colLaminaFechaNacimiento = 'fecha_nacimiento';
  static const String colLaminaEstatura = 'estatura_cm';
  static const String colLaminaPeso = 'peso_kg';
  static const String colLaminaEquipo = 'equipo_actual';
  static const String colLaminaEsEspecial = 'es_especial';
  static const String colLaminaFotoUrl = 'foto_url';
  static const String colLaminaIso3 = 'iso3';
  static const String colLaminaPosicion = 'posicion';

  // Users table columns
  static const String colUsuarioId = 'id';
  static const String colUsuarioNombre = 'nombre';
  static const String colUsuarioEmail = 'email';
  static const String colUsuarioPasswordHash = 'password_hash';
  static const String colUsuarioFechaRegistro = 'fecha_registro';

  // Collection table columns
  static const String colColeccionId = 'id';
  static const String colColeccionUsuarioId = 'usuario_id';
  static const String colColeccionLaminaId = 'lamina_id';
  static const String colColeccionCantidad = 'cantidad';
  static const String colColeccionFechaAgregada = 'fecha_agregada';

  // Trades table columns
  static const String colIntercambioId = 'id';
  static const String colIntercambioSolicitanteId = 'usuario_solicitante_id';
  static const String colIntercambioReceptorId = 'usuario_receptor_id';
  static const String colIntercambioEstado = 'estado';
  static const String colIntercambioTipo = 'tipo';
  static const String colIntercambioPuntoEncuentro = 'punto_encuentro';
  static const String colIntercambioFechaPropuesta = 'fecha_propuesta';
  static const String colIntercambioFechaConfirmacion = 'fecha_confirmacion';

  // Trade detail table columns
  static const String colIntercambioDetalleId = 'id';
  static const String colIntercambioDetalleIntercambioId = 'intercambio_id';
  static const String colIntercambioDetalleUsuarioId = 'usuario_id';
  static const String colIntercambioDetalleLaminaId = 'lamina_id';
  static const String colIntercambioDetalleDireccion = 'direccion';

  // Trade statuses
  static const String tradeStatusPending = 'PENDIENTE';
  static const String tradeStatusAccepted = 'ACEPTADO';
  static const String tradeStatusRejected = 'RECHAZADO';
  static const String tradeStatusCompleted = 'COMPLETADO';

  // Trade types
  static const String tradeTypePhysical = 'FISICA';
  static const String tradeTypeVirtual = 'VIRTUAL';

  // Trade directions
  static const String tradeDirectionOffers = 'OFRECE';
  static const String tradeDirectionWants = 'PIDE';

  // Groups
  static const List<String> groups = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L'];

  // Sticker positions
  static const int positionShield = 1;
  static const int positionTeamPhoto = 13;
  static const int totalStickersPerTeam = 20;
  static const int totalStickers = 960;
  static const int totalCountries = 48;

  // Timeouts
  static const Duration apiTimeout = Duration(seconds: 30);
}
