import 'package:flutter/material.dart';
import 'package:mini_game_project/theme/app_theme.dart';

class LetterCard extends StatelessWidget {
  final String letter;
  final bool isSelected;
  final VoidCallback onTap;

  const LetterCard({
    super.key,
    required this.letter,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primaryColor : Colors.white,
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
          child: Text(
            letter,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.white : AppTheme.textColor,
            ),
          ),
        ),
      ),
    );
  }
}