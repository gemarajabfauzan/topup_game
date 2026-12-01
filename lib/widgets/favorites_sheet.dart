import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/game_provider.dart';
import '../theme/app_colors.dart';
import 'game_detail_sheet.dart';

void showFavorites(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => FavoritesSheet(parentContext: context),
  );
}

class FavoritesSheet extends StatelessWidget {
  final BuildContext parentContext;

  const FavoritesSheet({super.key, required this.parentContext});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GameProvider>();
    final favs = provider.favoriteGames;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.favorite, color: Colors.pinkAccent),
                const SizedBox(width: 8),
                Text(
                  'Game favorit (${favs.length})',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (favs.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 28),
                child: Center(
                  child: Text(
                    'Belum ada game favorit.\nTekan ikon hati pada kartu game.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.textMuted, height: 1.5),
                  ),
                ),
              )
            else
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: favs.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 4),
                  itemBuilder: (context, index) {
                    final g = favs[index];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          g.imagePath,
                          width: 52,
                          height: 52,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                            width: 52,
                            height: 52,
                            color: g.color.withValues(alpha: 0.3),
                            alignment: Alignment.center,
                            child: Text(
                              g.initials,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: g.color,
                              ),
                            ),
                          ),
                        ),
                      ),
                      title: Text(
                        g.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      subtitle: Text(
                        '${g.publisher} • ${g.startPriceLabel}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textMuted,
                        ),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.favorite,
                            color: Colors.pinkAccent),
                        onPressed: () =>
                            context.read<GameProvider>().toggleFavorite(g.id),
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        showGameDetail(parentContext, g);
                      },
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
