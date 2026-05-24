import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/providers.dart';
import '../../providers/auth_provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_back_button.dart';

class InPersonValidationScreen extends ConsumerStatefulWidget {
  const InPersonValidationScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<InPersonValidationScreen> createState() =>
      _InPersonValidationScreenState();
}

class _InPersonValidationScreenState
    extends ConsumerState<InPersonValidationScreen> {
  final _stickerIdController = TextEditingController();
  String? _validationResult;
  bool _hasSticker = false;

  @override
  void dispose() {
    _stickerIdController.dispose();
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
        title: const Text('In-Person Validation'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppTheme.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: AppTheme.darkBgSecondary,
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.paddingMedium),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.info, color: AppTheme.accentGold),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Enter a sticker ID to check if you have it in your collection.',
                            style: TextStyle(color: AppTheme.textSecondary),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Format: XXXNN (e.g., COL10, ESP01, BRA20)',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.textTertiary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _stickerIdController,
              decoration: InputDecoration(
                labelText: 'Sticker ID',
                hintText: 'e.g., COL10',
                suffixIcon: _stickerIdController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _stickerIdController.clear();
                          setState(() {
                            _validationResult = null;
                          });
                        },
                      )
                    : null,
              ),
              onChanged: (value) {
                setState(() {});
              },
              textCapitalization: TextCapitalization.characters,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _stickerIdController.text.isNotEmpty
                    ? () => _validateSticker(context, ref, authState.usuario!.id)
                    : null,
                child: const Text('Check'),
              ),
            ),
            if (_validationResult != null) ...[
              const SizedBox(height: 24),
              _buildValidationResult(context),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _validateSticker(
    BuildContext context,
    WidgetRef ref,
    int usuarioId,
  ) async {
    final stickerId = _stickerIdController.text.toUpperCase();

    final repository = ref.read(coleccionRepositoryProvider);
    final hasIt = await repository.getColeccionItem(usuarioId, stickerId);

    setState(() {
      _hasSticker = hasIt != null;
      _validationResult = stickerId;
    });
  }

  Widget _buildValidationResult(BuildContext context) {
    final statusColor = _hasSticker ? AppTheme.successGreen : AppTheme.accentRed;
    final statusIcon = _hasSticker ? Icons.check_circle : Icons.cancel;
    final statusText =
        _hasSticker ? 'You have this sticker!' : 'You don\'t have this sticker';

    return Card(
      color: statusColor.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: AppTheme.borderRadiusMedium,
        side: BorderSide(color: statusColor),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.paddingMedium),
        child: Row(
          children: [
            Icon(statusIcon, color: statusColor, size: 32),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _validationResult!,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    statusText,
                    style: TextStyle(color: statusColor),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
