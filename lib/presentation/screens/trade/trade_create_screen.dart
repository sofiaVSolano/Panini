import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/providers.dart';
import '../../providers/trade_provider.dart';
import '../../providers/auth_provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/widgets/app_back_button.dart';

class TradeCreateScreen extends ConsumerStatefulWidget {
  const TradeCreateScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<TradeCreateScreen> createState() => _TradeCreateScreenState();
}

class _TradeCreateScreenState extends ConsumerState<TradeCreateScreen> {
  String _tradeType = AppConstants.tradeTypePhysical;
  int? _selectedReceptor;
  final _meetingPointController = TextEditingController();
  final List<String> _offerStickers = [];
  final List<String> _wantStickers = [];

  @override
  void dispose() {
    _meetingPointController.dispose();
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
        title: const Text('Create Trade'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.paddingLarge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTradeTypeSelector(),
              const SizedBox(height: 24),
              _buildTradeForm(context, ref, authState.usuario!.id),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTradeTypeSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Trade Type',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: SegmentedButton<String>(
                segments: const [
                  ButtonSegment(
                    value: AppConstants.tradeTypePhysical,
                    label: Text('Physical'),
                  ),
                  ButtonSegment(
                    value: AppConstants.tradeTypeVirtual,
                    label: Text('Virtual'),
                  ),
                ],
                selected: {_tradeType},
                onSelectionChanged: (Set<String> newSelection) {
                  setState(() {
                    _tradeType = newSelection.first;
                  });
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTradeForm(
    BuildContext context,
    WidgetRef ref,
    int usuarioId,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_tradeType == AppConstants.tradeTypePhysical)
          _buildPhysicalTradeForm(context, ref, usuarioId)
        else
          _buildVirtualTradeForm(context, ref, usuarioId),
        const SizedBox(height: 32),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _canCreateTrade() ? () => _createTrade(ref, usuarioId) : null,
            child: const Text('Create Trade'),
          ),
        ),
      ],
    );
  }

  Widget _buildPhysicalTradeForm(
    BuildContext context,
    WidgetRef ref,
    int usuarioId,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Meeting Point',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _meetingPointController,
          decoration: const InputDecoration(
            hintText: 'Enter meeting location',
            prefixIcon: Icon(Icons.location_on),
          ),
          maxLines: 2,
        ),
        const SizedBox(height: 24),
        _buildStickerSelection(context, ref, usuarioId),
      ],
    );
  }

  Widget _buildVirtualTradeForm(
    BuildContext context,
    WidgetRef ref,
    int usuarioId,
  ) {
    final usuariosAsync = ref.watch(allUsuariosProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Trade Partner',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 8),
        usuariosAsync.when(
          data: (usuarios) {
            final others = usuarios.where((u) => u.id != usuarioId).toList();
            return DropdownButton<int>(
              isExpanded: true,
              hint: const Text('Select trade partner'),
              value: _selectedReceptor,
              onChanged: (value) {
                setState(() {
                  _selectedReceptor = value;
                });
              },
              items: others
                  .map((user) => DropdownMenuItem(
                        value: user.id,
                        child: Text(user.nombre),
                      ))
                  .toList(),
            );
          },
          loading: () => const CircularProgressIndicator(),
          error: (err, stack) => Text('Error: $err'),
        ),
        const SizedBox(height: 24),
        _buildStickerSelection(context, ref, usuarioId),
      ],
    );
  }

  Widget _buildStickerSelection(
    BuildContext context,
    WidgetRef ref,
    int usuarioId,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Stickers',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 16),
        Text(
          'Stickers I Offer',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 8),
        _buildStickerList(context, ref, usuarioId, true),
        const SizedBox(height: 24),
        Text(
          'Stickers I Want',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 8),
        _buildStickerList(context, ref, usuarioId, false),
      ],
    );
  }

  Widget _buildStickerList(
    BuildContext context,
    WidgetRef ref,
    int usuarioId,
    bool isOffer,
  ) {
    final collectionAsync = ref.watch(collectionByUsuarioProvider(usuarioId));

    return collectionAsync.when(
      data: (collection) {
        final selectedList = isOffer ? _offerStickers : _wantStickers;
        
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: collection.map((item) {
            final isSelected = selectedList.contains(item.laminaId);
            return FilterChip(
              label: Text(item.laminaId),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  if (selected) {
                    selectedList.add(item.laminaId);
                  } else {
                    selectedList.remove(item.laminaId);
                  }
                });
              },
            );
          }).toList(),
        );
      },
      loading: () => const CircularProgressIndicator(),
      error: (err, stack) => Text('Error: $err'),
    );
  }

  bool _canCreateTrade() {
    if (_offerStickers.isEmpty || _wantStickers.isEmpty) return false;
    if (_tradeType == AppConstants.tradeTypePhysical && _meetingPointController.text.isEmpty) return false;
    if (_tradeType == AppConstants.tradeTypeVirtual && _selectedReceptor == null) return false;
    return true;
  }

  Future<void> _createTrade(WidgetRef ref, int usuarioId) async {
    final receptor = _tradeType == AppConstants.tradeTypeVirtual
        ? _selectedReceptor ?? 0
        : 0;

    final success = await ref.read(tradeStateProvider.notifier).createTrade(
          usuarioSolicitanteId: usuarioId,
          usuarioReceptorId: receptor,
          tipo: _tradeType,
          puntoEncuentro: _meetingPointController.text.isNotEmpty ? _meetingPointController.text : null,
          ofreceLaminaIds: _offerStickers,
          pideLaminaIds: _wantStickers,
        );

    if (mounted) {
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Trade created successfully!'),
            backgroundColor: AppTheme.successGreen,
          ),
        );
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to create trade'),
            backgroundColor: AppTheme.errorRed,
          ),
        );
      }
    }
  }
}
