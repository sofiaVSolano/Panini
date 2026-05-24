import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/providers.dart';
import '../../providers/trade_provider.dart';
import '../../providers/auth_provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/utils.dart';
import '../../../core/widgets/app_back_button.dart';
import '../../../domain/entities/intercambio.dart';

class TradeDashboardScreen extends ConsumerStatefulWidget {
  const TradeDashboardScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<TradeDashboardScreen> createState() =>
      _TradeDashboardScreenState();
}

class _TradeDashboardScreenState extends ConsumerState<TradeDashboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);

    if (!authState.isAuthenticated || authState.usuario == null) {
      return const Scaffold(body: SizedBox.shrink());
    }

    return Scaffold(
      appBar: AppBar(
        leading: const AppBackButton(fallbackRoute: '/home'),
        title: const Text('Trade Dashboard'),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Pending'),
            Tab(text: 'Accepted'),
            Tab(text: 'Completed'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildTradesList(
            ref,
            authState.usuario!.id,
            AppConstants.tradeStatusPending,
          ),
          _buildTradesList(
            ref,
            authState.usuario!.id,
            AppConstants.tradeStatusAccepted,
          ),
          _buildTradesList(
            ref,
            authState.usuario!.id,
            AppConstants.tradeStatusCompleted,
          ),
        ],
      ),
    );
  }

  Widget _buildTradesList(WidgetRef ref, int usuarioId, String status) {
    final tradesAsync = ref.watch(tradesByEstadoProvider((usuarioId, status)));

    return tradesAsync.when(
      data: (trades) {
        if (trades.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.swap_horiz,
                  size: 80,
                  color: AppTheme.textTertiary,
                ),
                const SizedBox(height: 16),
                const Text('No trades found'),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(AppTheme.paddingMedium),
          itemCount: trades.length,
          itemBuilder: (context, index) {
            return _buildTradeCard(context, ref, trades[index], usuarioId, status);
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) => Center(child: Text('Error: $err')),
    );
  }

  Widget _buildTradeCard(
    BuildContext context,
    WidgetRef ref,
    Intercambio trade,
    int usuarioId,
    String status,
  ) {
    final isInitiator = trade.usuarioSolicitanteId == usuarioId;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: _getStatusColor(status),
                borderRadius: AppTheme.borderRadiusSmall,
              ),
              child: Text(
                status,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                trade.tipo,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
        subtitle: Text(
          DateTimeUtil.formatDateTime(trade.fechaPropuesta),
          style: const TextStyle(fontSize: 12, color: AppTheme.textTertiary),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(AppTheme.paddingMedium),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTradeDetails(context, trade),
                if (trade.puntoEncuentro != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    'Meeting Point: ${trade.puntoEncuentro}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
                const SizedBox(height: 16),
                _buildActionButtons(
                  context,
                  ref,
                  trade,
                  usuarioId,
                  status,
                  isInitiator,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTradeDetails(BuildContext context, Intercambio trade) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Trade Details',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        Row(
          children: const [
            Expanded(child: Text('I Offer')),
            Expanded(child: Text('I Want')),
          ],
        ),
        const SizedBox(height: 4),
        const Divider(),
      ],
    );
  }

  Widget _buildActionButtons(
    BuildContext context,
    WidgetRef ref,
    Intercambio trade,
    int usuarioId,
    String status,
    bool isInitiator,
  ) {
    if (status == AppConstants.tradeStatusPending && !isInitiator) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          OutlinedButton(
            onPressed: () => _rejectTrade(ref, trade, usuarioId),
            child: const Text('Reject'),
          ),
          ElevatedButton(
            onPressed: () => _acceptTrade(ref, trade, usuarioId),
            child: const Text('Accept'),
          ),
        ],
      );
    }

    if (status == AppConstants.tradeStatusAccepted) {
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () => _completeTrade(ref, trade, usuarioId),
          child: const Text('Mark as Completed'),
        ),
      );
    }

    return const SizedBox.shrink();
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case AppConstants.tradeStatusPending:
        return AppTheme.warningOrange;
      case AppConstants.tradeStatusAccepted:
        return AppTheme.accentGold;
      case AppConstants.tradeStatusCompleted:
        return AppTheme.successGreen;
      default:
        return AppTheme.textTertiary;
    }
  }

  Future<void> _acceptTrade(WidgetRef ref, Intercambio trade, int usuarioId) async {
    final success =
        await ref.read(tradeStateProvider.notifier).acceptTrade(trade.id, usuarioId);

    if (mounted) {
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Trade accepted!'),
            backgroundColor: AppTheme.successGreen,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to accept trade'),
            backgroundColor: AppTheme.errorRed,
          ),
        );
      }
    }
  }

  Future<void> _rejectTrade(WidgetRef ref, Intercambio trade, int usuarioId) async {
    final success =
        await ref.read(tradeStateProvider.notifier).rejectTrade(trade.id, usuarioId);

    if (mounted) {
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Trade rejected'),
            backgroundColor: AppTheme.accentRed,
          ),
        );
      }
    }
  }

  Future<void> _completeTrade(WidgetRef ref, Intercambio trade, int usuarioId) async {
    final success =
        await ref.read(tradeStateProvider.notifier).completeTrade(trade.id, usuarioId);

    if (mounted) {
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Trade completed!'),
            backgroundColor: AppTheme.successGreen,
          ),
        );
      }
    }
  }
}
