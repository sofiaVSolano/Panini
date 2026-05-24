import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/providers.dart';
import '../../providers/collection_provider.dart';
import '../../providers/auth_provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_back_button.dart';
import '../../../domain/entities/lamina.dart';

class TeamAlbumScreen extends ConsumerWidget {
  final String iso3;

  const TeamAlbumScreen({Key? key, required this.iso3}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);
    final laminasAsync = ref.watch(laminasByIso3Provider(iso3));

    if (!authState.isAuthenticated || authState.usuario == null) {
      return const Scaffold(body: SizedBox.shrink());
    }

    return Scaffold(
      appBar: AppBar(
        leading: const AppBackButton(fallbackRoute: '/album'),
        title: const Text('Team Album'),
        centerTitle: true,
      ),
      body: laminasAsync.when(
        data: (laminas) {
          return GridView.builder(
            padding: const EdgeInsets.all(AppTheme.paddingMedium),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 5,
              childAspectRatio: 0.75,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemCount: laminas.length,
            itemBuilder: (context, index) {
              final lamina = laminas[index];
              return _buildStickerCard(
                context,
                ref,
                lamina,
                authState.usuario!.id,
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
    );
  }

  Widget _buildStickerCard(
    BuildContext context,
    WidgetRef ref,
    Lamina lamina,
    int usuarioId,
  ) {
    final collectionItemAsync = ref.watch(
      collectionItemProvider((usuarioId, lamina.id)),
    );

    return collectionItemAsync.when(
      data: (item) {
        final hasSticker = item != null;

        return GestureDetector(
          onTap: () => _showStickerDetails(context, lamina),
          onLongPress: () => _showStickerDetails(context, lamina),
          child: Card(
            elevation: hasSticker ? 8 : 2,
            shape: RoundedRectangleBorder(
              borderRadius: AppTheme.borderRadiusMedium,
              side: BorderSide(
                color: lamina.esEspecial && hasSticker
                    ? AppTheme.accentGold
                    : AppTheme.borderColor,
                width: lamina.esEspecial && hasSticker ? 2 : 1,
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: AppTheme.borderRadiusMedium,
                gradient: hasSticker
                    ? (lamina.esEspecial
                        ? AppTheme.goldGradient
                        : const LinearGradient(
                            colors: [
                              AppTheme.darkBgSecondary,
                              AppTheme.darkBgTertiary,
                            ],
                          ))
                    : AppTheme.grayscaleGradient,
              ),
              child: Stack(
                children: [
                  if (lamina.fotoUrl != null)
                    Positioned.fill(
                      child: ClipRRect(
                        borderRadius: AppTheme.borderRadiusMedium,
                        child: Image.network(
                          lamina.fotoUrl!,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, progress) {
                            if (progress == null) return child;
                            return const Center(
                              child: SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              ),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: AppTheme.darkBgSecondary,
                              child: const Center(
                                child: Icon(
                                  Icons.image_not_supported,
                                  color: AppTheme.textTertiary,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  Container(
                    decoration: BoxDecoration(
                      color: hasSticker
                          ? Colors.black.withOpacity(0.18)
                          : Colors.transparent,
                      borderRadius: AppTheme.borderRadiusMedium,
                    ),
                  ),
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (hasSticker) ...[
                          Text(
                            lamina.nombreSticker,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          if (lamina.posicion >= 2 && lamina.posicion <= 20)
                            Text(
                              'POS ${lamina.posicion}',
                              style: const TextStyle(
                                fontSize: 10,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                        ] else ...[
                          Text(
                            '${lamina.posicion}',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textTertiary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Icon(
                            Icons.image_not_supported,
                            color: AppTheme.textTertiary,
                            size: 20,
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (lamina.esEspecial && hasSticker)
                    Positioned(
                      top: 4,
                      right: 4,
                      child: Icon(
                        Icons.star,
                        color: Colors.yellow.shade700,
                        size: 16,
                      ),
                    ),
                  if (item != null && item.cantidad > 1)
                    Positioned(
                      bottom: 4,
                      right: 4,
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppTheme.accentRed,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 2,
                        ),
                        child: Text(
                          'x${item.cantidad}',
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                      ),
                    ),
                ],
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
      error: (err, stack) => Card(child: Center(child: Text('Error'))),
    );
  }

  void _showStickerDetails(BuildContext context, Lamina lamina) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(AppTheme.paddingLarge),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  height: 4,
                  width: 40,
                  decoration: BoxDecoration(
                    color: AppTheme.borderColor,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                lamina.nombreSticker,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              _detailRow('Position', 'Pos ${lamina.posicion}'),
              if (lamina.fechaNacimiento != null)
                _detailRow('Birth Date', lamina.fechaNacimiento!),
              if (lamina.estaturaCm != null)
                _detailRow('Height', '${lamina.estaturaCm} cm'),
              if (lamina.pesoKg != null)
                _detailRow('Weight', '${lamina.pesoKg} kg'),
              if (lamina.equipoActual != null)
                _detailRow('Club', lamina.equipoActual!),
              const SizedBox(height: 8),
              if (lamina.esEspecial)
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme.accentGold.withOpacity(0.2),
                    borderRadius: AppTheme.borderRadiusSmall,
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.star, color: AppTheme.accentGold),
                      SizedBox(width: 8),
                      Text('Special Sticker'),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppTheme.textSecondary)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
