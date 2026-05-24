import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/intercambio.dart';
import 'providers.dart';

class TradeState {
  final bool isLoading;
  final List<Intercambio> trades;
  final String? error;

  TradeState({
    this.isLoading = false,
    this.trades = const [],
    this.error,
  });

  TradeState copyWith({
    bool? isLoading,
    List<Intercambio>? trades,
    String? error,
  }) {
    return TradeState(
      isLoading: isLoading ?? this.isLoading,
      trades: trades ?? this.trades,
      error: error ?? this.error,
    );
  }
}

class TradeNotifier extends Notifier<TradeState> {
  @override
  TradeState build() {
    return TradeState();
  }

  Future<void> loadTrades(int usuarioId) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final repository = ref.read(intercambioRepositoryProvider);
      final trades = await repository.getIntercambiosByUsuario(usuarioId);

      state = state.copyWith(
        trades: trades,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        error: e.toString(),
        isLoading: false,
      );
    }
  }

  Future<bool> createTrade({
    required int usuarioSolicitanteId,
    required int usuarioReceptorId,
    required String tipo,
    String? puntoEncuentro,
    required List<String> ofreceLaminaIds,
    required List<String> pideLaminaIds,
  }) async {
    try {
      final repository = ref.read(intercambioRepositoryProvider);
      await repository.createTrade(
        usuarioSolicitanteId: usuarioSolicitanteId,
        usuarioReceptorId: usuarioReceptorId,
        tipo: tipo,
        puntoEncuentro: puntoEncuentro,
        ofreceLaminaIds: ofreceLaminaIds,
        pideLaminaIds: pideLaminaIds,
      );

      await loadTrades(usuarioSolicitanteId);
      return true;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      return false;
    }
  }

  Future<bool> acceptTrade(int intercambioId, int usuarioId) async {
    try {
      final repository = ref.read(intercambioRepositoryProvider);
      await repository.acceptTrade(intercambioId);

      await loadTrades(usuarioId);
      return true;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      return false;
    }
  }

  Future<bool> rejectTrade(int intercambioId, int usuarioId) async {
    try {
      final repository = ref.read(intercambioRepositoryProvider);
      await repository.rejectTrade(intercambioId);

      await loadTrades(usuarioId);
      return true;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      return false;
    }
  }

  Future<bool> completeTrade(int intercambioId, int usuarioId) async {
    try {
      final repository = ref.read(intercambioRepositoryProvider);
      await repository.completeTrade(intercambioId);

      await loadTrades(usuarioId);
      return true;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      return false;
    }
  }
}

final tradeStateProvider = NotifierProvider<TradeNotifier, TradeState>(
  () => TradeNotifier(),
);

final tradesProvider = FutureProvider.family<List<Intercambio>, int>(
  (ref, usuarioId) async {
    final repository = ref.read(intercambioRepositoryProvider);
    return repository.getIntercambiosByUsuario(usuarioId);
  },
);

final completedTradesCountProvider = FutureProvider.family<int, int>(
  (ref, usuarioId) async {
    final repository = ref.read(intercambioRepositoryProvider);
    return repository.getCompletedTradesCount(usuarioId);
  },
);
