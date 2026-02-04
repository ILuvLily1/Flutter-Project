import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'features/game/game_screen.dart';

class PuzzleSliderApp extends StatelessWidget {
  const PuzzleSliderApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Puzzle Slider',
      theme: AppTheme.lightTheme,
      home: const GameScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
