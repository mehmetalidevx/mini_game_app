import 'package:flutter/material.dart';
import 'package:mini_game_project/theme/app_theme.dart';
import 'dart:math';

class WordPuzzleGame extends StatefulWidget {
  const WordPuzzleGame({super.key});

  @override
  State<WordPuzzleGame> createState() => _WordPuzzleGameState();
}

class _WordPuzzleGameState extends State<WordPuzzleGame> {
  final List<Map<String, dynamic>> _wordList = [
    {'word': 'CAT', 'hint': 'A small furry animal that says meow'},
    {'word': 'DOG', 'hint': 'A loyal pet that barks'},
    {'word': 'SUN', 'hint': 'It shines during the day'},
    {'word': 'BALL', 'hint': 'A round toy you can throw and catch'},
    {'word': 'FISH', 'hint': 'It swims in water'},
    {'word': 'BOOK', 'hint': 'You read stories in it'},
    {'word': 'TREE', 'hint': 'It grows in forests and has leaves'},
    {'word': 'STAR', 'hint': 'Twinkles in the night sky'},
  ];
  
  late Map<String, dynamic> _currentPuzzle;
  late List<String> _scrambledLetters;
  List<String?> _userAnswer = [];
  bool _isCorrect = false;
  
  @override
  void initState() {
    super.initState();
    _selectNewPuzzle();
  }
  
  void _selectNewPuzzle() {
    // Select a random word from the list
    _currentPuzzle = _wordList[Random().nextInt(_wordList.length)];
    
    // Create scrambled letters
    _scrambledLetters = _currentPuzzle['word'].split('')..shuffle(Random());
    
    // Initialize user answer with nulls
    _userAnswer = List.generate(_currentPuzzle['word'].length, (index) => null);
    
    _isCorrect = false;
  }
  
  void _addLetter(String letter, int index) {
    // Find the first empty slot in the answer
    int? emptySlot = _userAnswer.indexOf(null);
    if (emptySlot != -1) {
      setState(() {
        _userAnswer[emptySlot] = letter;
        _scrambledLetters[index] = '';  // Remove the letter from available options
        
        // Check if the answer is complete and correct
        if (!_userAnswer.contains(null)) {
          String userWord = _userAnswer.join();
          _isCorrect = userWord == _currentPuzzle['word'];
        }
      });
    }
  }
  
  void _removeLetter(int index) {
    if (index < _userAnswer.length && _userAnswer[index] != null) {
      setState(() {
        // Find the first empty position in scrambled letters to put the letter back
        int emptyPos = _scrambledLetters.indexOf('');
        if (emptyPos != -1) {
          _scrambledLetters[emptyPos] = _userAnswer[index]!;
        } else {
          _scrambledLetters.add(_userAnswer[index]!);
        }
        
        _userAnswer[index] = null;
        _isCorrect = false;
      });
    }
  }
  
  void _resetPuzzle() {
    setState(() {
      _selectNewPuzzle();
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Word Puzzle'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _resetPuzzle,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Hint section
            Container(
              padding: const EdgeInsets.all(16),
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
                  const Text(
                    'Hint:',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _currentPuzzle['hint'],
                    style: const TextStyle(
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            
            // User answer section
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_userAnswer.length, (index) {
                return _buildAnswerSlot(index);
              }),
            ),
            
            const SizedBox(height: 16),
            
            // Result message
            if (_isCorrect)
              const Center(
                child: Text(
                  '🎉 Correct! 🎉',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ),
            
            const Spacer(),
            
            // Available letters section
            Container(
              padding: const EdgeInsets.all(16),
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
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 10,
                runSpacing: 10,
                children: List.generate(_scrambledLetters.length, (index) {
                  return _buildLetterTile(index);
                }),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Next button (only shown when correct)
            if (_isCorrect)
              ElevatedButton(
                onPressed: _resetPuzzle,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),
                child: const Text('Next Word'),
              ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildAnswerSlot(int index) {
    return GestureDetector(
      onTap: () {
        if (_userAnswer[index] != null) {
          _removeLetter(index);
        }
      },
      child: Container(
        width: 50,
        height: 50,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: _userAnswer[index] != null ? AppTheme.primaryColor : Colors.grey[200],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            _userAnswer[index] ?? '',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
  
  Widget _buildLetterTile(int index) {
    return _scrambledLetters[index].isEmpty
        ? const SizedBox(width: 50, height: 50)
        : GestureDetector(
            onTap: () {
              _addLetter(_scrambledLetters[index], index);
            },
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: AppTheme.accentColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  _scrambledLetters[index],
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          );
  }
}