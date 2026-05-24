import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/coleccion_usuario.dart';
import 'providers.dart';
import 'auth_provider.dart';

class CollectionState {
  final bool isLoading;
  final List<ColeccionUsuario> items;
  final String? error;
  final int totalCount;
  final double completionPercentage;

  CollectionState({
    this.isLoading = false,
    this.items = const [],
    this.error,
    this.totalCount = 0,
    this.completionPercentage = 0.0,
  });

  CollectionState copyWith({
    bool? isLoading,
    List<ColeccionUsuario>? items,
    String? error,
    int? totalCount,
    double? completionPercentage,
  }) {
    return CollectionState(
      isLoading: isLoading ?? this.isLoading,
      items: items ?? this.items,
      error: error ?? this.error,
      totalCount: totalCount ?? this.totalCount,
      completionPercentage: completionPercentage ?? this.completionPercentage,
    );
  }
}

class CollectionNotifier extends Notifier<CollectionState> {
  @override
  CollectionState build() {
    _init();
    return CollectionState();
  }

  void _init() {
    ref.listen(authStateProvider, (_, authState) {
      if (authState.isAuthenticated && authState.usuario != null) {
        loadCollection(authState.usuario!.id);
      } else {
        state = CollectionState();
      }
    });
  }

  Future<void> loadCollection(int usuarioId) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final repository = ref.read(coleccionRepositoryProvider);
      final items = await repository.getColeccionByUsuarioId(usuarioId);
      final count = await repository.getColeccionCount(usuarioId);
      final percentage = await repository.getCompletionPercentage(usuarioId);

      state = state.copyWith(
        items: items,
        totalCount: count,
        completionPercentage: percentage,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        error: e.toString(),
        isLoading: false,
      );
    }
  }

  Future<bool> addSticker(int usuarioId, String laminaId) async {
    try {
      final repository = ref.read(coleccionRepositoryProvider);
      await repository.addToCollection(usuarioId, laminaId);
      
      await loadCollection(usuarioId);
      return true;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      return false;
    }
  }

  Future<bool> hasDuplicate(int usuarioId, String laminaId) async {
    try {
      final repository = ref.read(coleccionRepositoryProvider);
      final item = await repository.getColeccionItem(usuarioId, laminaId);
      return item != null && item.cantidad > 1;
    } catch (e) {
      return false;
    }
  }
}

final collectionStateProvider = NotifierProvider<CollectionNotifier, CollectionState>(
  () => CollectionNotifier(),
);

final collectionItemProvider = FutureProvider.family<ColeccionUsuario?, (int, String)>(
  (ref, params) async {
    final repository = ref.read(coleccionRepositoryProvider);
    return repository.getColeccionItem(params.$1, params.$2);
  },
);

final duplicatesCountProvider = FutureProvider.family<int, int>(
  (ref, usuarioId) async {
    final repository = ref.read(coleccionRepositoryProvider);
    return repository.getDuplicatesCount(usuarioId);
  },
);

final collectionByGrupoProvider = FutureProvider.family<int, (int, String)>(
  (ref, params) async {
    final repository = ref.read(coleccionRepositoryProvider);
    return repository.getColeccionByGrupo(params.$1, params.$2);
  },
);
