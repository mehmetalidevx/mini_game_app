import 'package:flutter/material.dart';
import 'package:mini_game_project/theme/app_theme.dart';
import 'dart:math';

class MatchingGame extends StatefulWidget {
  const MatchingGame({super.key});

  @override
  State<MatchingGame> createState() => _MatchingGameState();
}

class _MatchingGameState extends State<MatchingGame> {
  final List<String> _emojis = [
    '🐶', '🐱', '🐭', '🐹', '🐰', '🦊', '🐻', '🐼',
    '🐶', '🐱', '🐭', '🐹', '🐰', '🦊', '🐻', '🐼',
  ];
  
  List<bool> _flipped = [];
  List<bool> _matched = [];
  int? _previousIndex;
  bool _isProcessing = false;
  int _moves = 0;
  int _matches = 0;
  
  @override
  void initState() {
    super.initState();
    _initializeGame();
  }
  
  void _initializeGame() {
    // Shuffle the emojis
    _emojis.shuffle(Random());
    
    // Initialize flipped and matched states
    _flipped = List.generate(_emojis.length, (index) => false);
    _matched = List.generate(_emojis.length, (index) => false);
    _previousIndex = null;
    _moves = 0;
    _matches = 0;
  }
  
  void _resetGame() {
    setState(() {
      _initializeGame();
    });
  }
  
  void _onCardTap(int index) {
    // Prevent tapping during processing or if card is already flipped/matched
    if (_isProcessing || _flipped[index] || _matched[index]) {
      return;
    }
    
    setState(() {
      _flipped[index] = true;
      
      if (_previousIndex == null) {
        // First card flipped
        _previousIndex = index;
      } else {
        // Second card flipped
        _moves++;
        _isProcessing = true;
        
        // Check if cards match
        if (_emojis[_previousIndex!] == _emojis[index]) {
          // Match found
          _matched[_previousIndex!] = true;
          _matched[index] = true;
          _matches++;
          _previousIndex = null;
          _isProcessing = false;
        } else {
          // No match, flip back after delay
          Future.delayed(const Duration(milliseconds: 1000), () {
            setState(() {
              _flipped[_previousIndex!] = false;
              _flipped[index] = false;
              _previousIndex = null;
              _isProcessing = false;
            });
          });
        }
      }
    });
  }
  
  @override
  Widget build(BuildContext context) {
    bool gameCompleted = _matches == _emojis.length ~/ 2;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Memory Match'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _resetGame,
          ),
        ],
      ),
      body: Column(
        children: [
          // Game stats
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatCard('Moves', _moves.toString()),
                _buildStatCard('Matches', '$_matches/${_emojis.length ~/ 2}'),
              ],
            ),
          ),
          
          // Game grid
          Expanded(
            child: gameCompleted
                ? _buildCompletionScreen()
                : _buildGameGrid(),
          ),
        ],
      ),
    );
  }
  
  Widget _buildStatCard(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildGameGrid() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 1,
        ),
        itemCount: _emojis.length,
        itemBuilder: (context, index) {
          return _buildCard(index);
        },
      ),
    );
  }
  
  Widget _buildCard(int index) {
    return GestureDetector(
      onTap: () => _onCardTap(index),
      child: Container(
        decoration: BoxDecoration(
          color: _matched[index]
              ? AppTheme.accentColor.withOpacity(0.3)
              : _flipped[index]
                  ? Colors.white
                  : AppTheme.primaryColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: _flipped[index] || _matched[index]
              ? Text(
                  _emojis[index],
                  style: const TextStyle(fontSize: 32),
                )
              : const Icon(
                  Icons.question_mark,
                  color: Colors.white,
                ),
        ),
      ),
    );
  }
  
  Widget _buildCompletionScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            '🎉 Congratulations! 🎉',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryColor,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'You completed the game in $_moves moves!',
            style: const TextStyle(
              fontSize: 18,
              color: AppTheme.textColor,
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: _resetGame,
            child: const Text('Play Again'),
          ),
        ],
      ),
    );
  }
}