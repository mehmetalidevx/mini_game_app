import 'package:flutter/material.dart';
import 'package:mini_game_project/models/game_item.dart';
import 'package:mini_game_project/screens/games/alphabet_game.dart';
import 'package:mini_game_project/screens/games/counting_game.dart';
import 'package:mini_game_project/screens/games/matching_game.dart';
import 'package:mini_game_project/screens/games/word_puzzle_game.dart';
import 'package:mini_game_project/theme/app_theme.dart';
import 'package:mini_game_project/widgets/game_card.dart';
import 'package:flutter_animate/flutter_animate.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<GameItem> games = [
      GameItem(
        id: 'alphabet',
        title: 'Alphabet Adventure',
        description: 'Learn letters and sounds',
        icon: 'assets/images/alphabet_icon.png',
        color: const Color(0xFFFFD465),
        route: const AlphabetGame(),
      ),
      GameItem(
        id: 'counting',
        title: 'Counting Fun',
        description: 'Learn numbers and counting',
        icon: 'assets/images/counting_icon.png',
        color: const Color(0xFF6A5AE0),
        route: const CountingGame(),
      ),
      GameItem(
        id: 'matching',
        title: 'Memory Match',
        description: 'Match pairs and train memory',
        icon: 'assets/images/matching_icon.png',
        color: const Color(0xFFFF8FA2),
        route: const MatchingGame(),
      ),
      GameItem(
        id: 'word_puzzle',
        title: 'Word Puzzle',
        description: 'Build vocabulary with fun puzzles',
        icon: 'assets/images/word_icon.png',
        color: const Color(0xFF7ED957),
        route: const WordPuzzleGame(),
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Text(
                'Kids Learning Games',
                style: Theme.of(context).textTheme.displayMedium,
              ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.2, end: 0),
              const SizedBox(height: 8),
              Text(
                'Choose a fun game to play and learn!',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppTheme.lightTextColor,
                    ),
              ).animate().fadeIn(duration: 800.ms, delay: 200.ms),
              const SizedBox(height: 30),
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.8,
                  ),
                  itemCount: games.length,
                  itemBuilder: (context, index) {
                    return GameCard(
                      game: games[index],
                    ).animate().fadeIn(
                          duration: 600.ms,
                          delay: Duration(milliseconds: 300 + (index * 100)),
                        );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}