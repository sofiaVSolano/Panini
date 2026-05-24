import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/providers.dart';
import '../../providers/collection_provider.dart';
import '../../providers/auth_provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_back_button.dart';

class StickerRegistrationScreen extends ConsumerStatefulWidget {
  const StickerRegistrationScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<StickerRegistrationScreen> createState() =>
      _StickerRegistrationScreenState();
}

class _StickerRegistrationScreenState
    extends ConsumerState<StickerRegistrationScreen> {
  final _stickerIdController = TextEditingController();
  String? _selectedIso3;
  int? _selectedPosition;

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
        title: const Text('Register Sticker'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.paddingLarge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Add a New Sticker',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 24),
              _buildForm(context, ref, authState.usuario!.id),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildForm(BuildContext context, WidgetRef ref, int usuarioId) {
    final paisesAsync = ref.watch(allPaisesProvider);

    return paisesAsync.when(
      data: (paises) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select Country',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            DropdownButton<String>(
              isExpanded: true,
              hint: const Text('Select a country'),
              value: _selectedIso3,
              onChanged: (value) {
                setState(() {
                  _selectedIso3 = value;
                  _selectedPosition = null;
                });
              },
              items: paises
                  .map((pais) => DropdownMenuItem(
                        value: pais.iso3,
                        child: Text(pais.pais),
                      ))
                  .toList(),
            ),
            const SizedBox(height: 24),
            if (_selectedIso3 != null) ...[
              Text(
                'Select Sticker Position (1-20)',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 8),
              DropdownButton<int>(
                isExpanded: true,
                hint: const Text('Select position'),
                value: _selectedPosition,
                onChanged: (value) {
                  setState(() {
                    _selectedPosition = value;
                  });
                },
                items: List.generate(20, (index) => index + 1)
                    .map((pos) => DropdownMenuItem(
                          value: pos,
                          child: Text('Position $pos'),
                        ))
                    .toList(),
              ),
            ],
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _selectedIso3 != null && _selectedPosition != null
                    ? () => _addSticker(context, ref, usuarioId)
                    : null,
                child: const Text('Add to Collection'),
              ),
            ),
          ],
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) => Center(child: Text('Error: $err')),
    );
  }

  Future<void> _addSticker(
    BuildContext context,
    WidgetRef ref,
    int usuarioId,
  ) async {
    final laminaId = '$_selectedIso3${_selectedPosition.toString().padLeft(2, '0')}';

    // Access the provider through ref.read using the proper type annotation
    final repository = ref.read(coleccionRepositoryProvider);
    final existing = await repository.getColeccionItem(usuarioId, laminaId);

    if (existing != null) {
      if (mounted) {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Text('Duplicate Detected'),
              content: Text(
                'You already have this sticker (${existing.cantidad}x). Add to duplicates?',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () async {
                    await ref
                        .read(collectionStateProvider.notifier)
                        .addSticker(usuarioId, laminaId);
                    if (mounted) {
                      Navigator.pop(context);
                      _showSuccess(context, 'Added to duplicates!');
                    }
                  },
                  child: const Text('Yes, Add'),
                ),
              ],
            );
          },
        );
      }
    } else {
      await ref
          .read(collectionStateProvider.notifier)
          .addSticker(usuarioId, laminaId);
      if (mounted) {
        _showSuccess(context, 'Sticker added successfully!');
        setState(() {
          _selectedIso3 = null;
          _selectedPosition = null;
        });
      }
    }
  }

  void _showSuccess(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppTheme.successGreen,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
