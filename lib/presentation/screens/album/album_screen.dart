import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/providers.dart';
import '../../providers/collection_provider.dart';
import '../../providers/auth_provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_back_button.dart';
import '../../../domain/entities/pais.dart';

class AlbumScreen extends ConsumerWidget {
  const AlbumScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);
    final collectionState = ref.watch(collectionStateProvider);

    if (!authState.isAuthenticated || authState.usuario == null) {
      Future.microtask(() => context.go('/login'));
      return const Scaffold(body: SizedBox.shrink());
    }

    return Scaffold(
      appBar: AppBar(
        leading: const AppBackButton(fallbackRoute: '/home'),
        title: const Text('My Album'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppTheme.paddingMedium),
            child: Column(
              children: [
                Text(
                  '${collectionState.totalCount}/960 Stickers',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: AppTheme.borderRadiusSmall,
                  child: LinearProgressIndicator(
                    value: collectionState.completionPercentage,
                    minHeight: 12,
                    backgroundColor: AppTheme.borderColor,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      AppTheme.accentGold,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${(collectionState.completionPercentage * 100).toStringAsFixed(1)}% Complete',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Expanded(
            child: _buildGroupsView(ref, authState.usuario!.id),
          ),
        ],
      ),
    );
  }

  Widget _buildGroupsView(WidgetRef ref, int usuarioId) {
    final paisesAsync = ref.watch(albumGroupsProvider);

    return paisesAsync.when(
      data: (grupos) {
        return ListView.builder(
          padding: const EdgeInsets.all(AppTheme.paddingMedium),
          itemCount: grupos.length,
          itemBuilder: (context, index) {
            final grupo = grupos[index];
            return _buildGrupoSection(context, ref, grupo, usuarioId);
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) => Center(child: Text('Error: $err')),
    );
  }

  Widget _buildGrupoSection(
    BuildContext context,
    WidgetRef ref,
    String grupo,
    int usuarioId,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Group $grupo',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppTheme.accentGold,
              ),
        ),
        const SizedBox(height: 12),
        _buildCountriesGrid(context, ref, grupo, usuarioId),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildCountriesGrid(
    BuildContext context,
    WidgetRef ref,
    String grupo,
    int usuarioId,
  ) {
    final paisesAsync = ref.watch(countriesByGroupProvider(grupo));

    return paisesAsync.when(
      data: (paises) {
        return GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: paises.length,
          itemBuilder: (context, index) {
            final pais = paises[index];
            return _buildCountryCard(context, ref, pais, usuarioId);
          },
        );
      },
      loading: () => const SizedBox(
        height: 100,
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (err, stack) => Center(child: Text('Error: $err')),
    );
  }

  Widget _buildCountryCard(
    BuildContext context,
    WidgetRef ref,
    Pais pais,
    int usuarioId,
  ) {
    final countAsync = ref.watch(
      collectionByIso3Provider((usuarioId, pais.iso3)),
    );

    return countAsync.when(
      data: (count) {
        return GestureDetector(
          onTap: () => context.go('/team-album/${pais.iso3}'),
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: AppTheme.borderRadiusMedium,
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: AppTheme.borderRadiusMedium,
                gradient: count == 20
                    ? AppTheme.goldGradient
                    : const LinearGradient(
                        colors: [
                          AppTheme.darkBgSecondary,
                          AppTheme.darkBgTertiary,
                        ],
                      ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.paddingMedium),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      pais.pais,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppTheme.paddingSmall,
                        vertical: AppTheme.paddingXSmall,
                      ),
                      decoration: BoxDecoration(
                        color: count == 20
                            ? Colors.black.withOpacity(0.2)
                            : AppTheme.borderColor,
                        borderRadius: AppTheme.borderRadiusSmall,
                      ),
                      child: Text(
                        '$count/20',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (count == 20)
                      const Icon(Icons.check_circle, color: Colors.white)
                    else
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: count / 20,
                          minHeight: 4,
                          backgroundColor: AppTheme.borderColor,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            AppTheme.accentRed,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
      loading: () => const Card(
        child: SizedBox.expand(
          child: Center(child: CircularProgressIndicator()),
        ),
      ),
      error: (err, stack) => Card(child: Center(child: Text('Error: $err'))),
    );
  }
}
