import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/providers.dart';
import '../../providers/collection_provider.dart';
import '../../providers/trade_provider.dart';
import '../../providers/auth_provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/utils.dart';
import '../../../core/widgets/app_back_button.dart';
// Removed unused import

class StatisticsScreen extends ConsumerWidget {
  const StatisticsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);

    if (!authState.isAuthenticated || authState.usuario == null) {
      return const Scaffold(body: SizedBox.shrink());
    }

    return Scaffold(
      appBar: AppBar(
        leading: const AppBackButton(fallbackRoute: '/home'),
        title: const Text('Statistics'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.paddingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildOverallStats(context, ref, authState.usuario!.id),
              const SizedBox(height: 24),
              _buildGroupStats(context, ref, authState.usuario!.id),
              const SizedBox(height: 24),
              _buildTradeStats(context, ref, authState.usuario!.id),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOverallStats(
    BuildContext context,
    WidgetRef ref,
    int usuarioId,
  ) {
    final collectionState = ref.watch(collectionStateProvider);
    final duplicatesAsync = ref.watch(duplicatesCountProvider(usuarioId));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Overall Progress',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppTheme.accentGold,
              ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppTheme.paddingLarge),
            child: Column(
              children: [
                _buildStatRow(
                  'Total Stickers',
                  '${collectionState.totalCount}/960',
                  Colors.white,
                ),
                const SizedBox(height: 12),
                _buildStatRow(
                  'Completion',
                  NumberUtil.formatPercentage(collectionState.completionPercentage),
                  AppTheme.accentGold,
                ),
                const SizedBox(height: 16),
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
                const SizedBox(height: 16),
                duplicatesAsync.when(
                  data: (count) => _buildStatRow(
                    'Duplicates Available',
                    count.toString(),
                    AppTheme.accentRed,
                  ),
                  loading: () => const CircularProgressIndicator(),
                  error: (err, stack) => Text('Error: $err'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGroupStats(BuildContext context, WidgetRef ref, int usuarioId) {
    final gruposAsync = ref.watch(albumGroupsProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Stickers per Group',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppTheme.accentGold,
              ),
        ),
        const SizedBox(height: 16),
        gruposAsync.when(
          data: (grupos) {
            return GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 1.0,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: grupos.length,
              itemBuilder: (context, index) {
                final grupo = grupos[index];
                return _buildGroupCard(context, ref, grupo, usuarioId);
              },
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, stack) => Center(child: Text('Error: $err')),
        ),
      ],
    );
  }

  Widget _buildGroupCard(
    BuildContext context,
    WidgetRef ref,
    String grupo,
    int usuarioId,
  ) {
    final countAsync = ref.watch(collectionByGrupoProvider((usuarioId, grupo)));

    return countAsync.when(
      data: (count) {
        final percentage = count / 96; // 4 countries × 20 stickers + buffer
        final isComplete = count >= 80; // Approximate completion

        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: AppTheme.borderRadiusMedium,
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: AppTheme.borderRadiusMedium,
              gradient: isComplete
                  ? AppTheme.goldGradient
                  : const LinearGradient(
                      colors: [
                        AppTheme.darkBgSecondary,
                        AppTheme.darkBgTertiary,
                      ],
                    ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Group $grupo',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  count.toString(),
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${(percentage * 100).toStringAsFixed(0)}%',
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
        );
      },
      loading: () => const Card(
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (err, stack) => Card(child: Center(child: Text('Error'))),
    );
  }

  Widget _buildTradeStats(BuildContext context, WidgetRef ref, int usuarioId) {
    final completedAsync = ref.watch(completedTradesCountProvider(usuarioId));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Trading Activity',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppTheme.accentGold,
              ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppTheme.paddingLarge),
            child: completedAsync.when(
              data: (count) => _buildStatRow(
                'Completed Trades',
                count.toString(),
                AppTheme.successGreen,
              ),
              loading: () => const CircularProgressIndicator(),
              error: (err, stack) => Text('Error: $err'),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatRow(String label, String value, Color valueColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: AppTheme.textSecondary,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: valueColor,
          ),
        ),
      ],
    );
  }
}
