import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/game_provider.dart';
import '../theme/app_colors.dart';
import '../widgets/category_chips.dart';
import '../widgets/favorites_sheet.dart';
import '../widgets/game_card.dart';
import '../widgets/game_detail_sheet.dart';
import '../widgets/promo_carousel.dart';
import '../widgets/search_field.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GameProvider>();
    final games = provider.filteredGames;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            _buildHeader(context, provider.favoriteCount),
            const SizedBox(height: 14),
            const GameSearchField(),
            const SizedBox(height: 14),
            const PromoCarousel(),
            const SizedBox(height: 16),
            const CategoryChips(),
            const SizedBox(height: 16),
            const Row(
              children: [
                Icon(Icons.sports_esports, color: AppColors.accent, size: 20),
                SizedBox(width: 8),
                Text(
                  'Top Up Games',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (games.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 40),
                child: Center(
                  child: Text(
                    'Game tidak ditemukan.',
                    style: TextStyle(color: AppColors.textMuted),
                  ),
                ),
              )
            else
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: games.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.72,
                ),
                itemBuilder: (context, index) {
                  final game = games[index];
                  return GameCard(
                    game: game,
                    isFavorite: provider.isFavorite(game.id),
                    onFavorite: () =>
                        context.read<GameProvider>().toggleFavorite(game.id),
                    onTap: () => showGameDetail(context, game),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, int favoriteCount) {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Halo, Gamer',
                style: TextStyle(fontSize: 12, color: AppColors.textMuted),
              ),
              Text(
                'ZANVERSE.COM',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.accent,
                ),
              ),
            ],
          ),
        ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(14),
              ),
              child: IconButton(
                onPressed: () => showFavorites(context),
                icon: Icon(
                  favoriteCount > 0 ? Icons.favorite : Icons.favorite_border,
                  color: Colors.pinkAccent,
                ),
              ),
            ),
            if (favoriteCount > 0)
              Positioned(
                top: -4,
                right: -4,
                child: Container(
                  constraints:
                      const BoxConstraints(minWidth: 20, minHeight: 20),
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    color: AppColors.accent,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '$favoriteCount',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
