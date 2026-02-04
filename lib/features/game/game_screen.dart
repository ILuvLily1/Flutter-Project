import 'dart:async';
import 'package:flutter/material.dart';
import '../../../logic/puzzle_engine.dart';
import '../../../data/storage/best_score_store.dart';
import '../../../theme/colors.dart';
import '../../../theme/text_styles.dart';
import '../settings/settings_sheet.dart';
import 'widgets/puzzle_board.dart';
import 'widgets/top_stats_bar.dart';
import 'widgets/bottom_controls.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late PuzzleEngine _engine;
  late Timer _timer;
  int _timeSeconds = 0;
  bool _timerRunning = false;
  bool _hasStarted = false;
  Map<String, int?>? _bestScore;
  final BestScoreStore _scoreStore = BestScoreStore();
  
  @override
  void initState() {
    super.initState();
    _engine = PuzzleEngine();
    _engine.initialize(4);
    _timer = Timer.periodic(const Duration(seconds: 1), _updateTimer);
    _loadBestScore();
  }
  
  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }
  
  void _loadBestScore() async {
    final best = await _scoreStore.getBestScore(_engine.size);
    setState(() {
      _bestScore = best;
    });
  }
  
  void _updateTimer(Timer timer) {
    if (_timerRunning) {
      setState(() {
        _timeSeconds++;
      });
    }
  }
  
  void _startTimer() {
    if (!_hasStarted) {
      setState(() {
        _hasStarted = true;
        _timerRunning = true;
      });
    }
  }
  
  void _stopTimer() {
    setState(() {
      _timerRunning = false;
    });
  }
  
  void _resetTimer() {
    setState(() {
      _timeSeconds = 0;
      _timerRunning = false;
      _hasStarted = false;
    });
  }
  
  void _onTileTap(int index) {
    if (_engine.isWon) return;
    
    final moved = _engine.moveTile(index);
    if (moved) {
      _startTimer();
      setState(() {});
      
      if (_engine.isWon) {
        _stopTimer();
        _saveBestScore();
        _showWinDialog();
      }
    }
  }
  
  void _saveBestScore() async {
    await _scoreStore.saveBestScore(
      _engine.size,
      _engine.moves,
      _timeSeconds,
    );
    _loadBestScore();
  }
  
  void _showWinDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => _WinDialog(
        moves: _engine.moves,
        timeSeconds: _timeSeconds,
        onPlayAgain: () {
          Navigator.pop(context);
          _onShuffle();
        },
      ),
    );
  }
  
  void _onShuffle() {
    _engine.shuffle();
    _resetTimer();
    setState(() {});
  }
  
  void _onReset() {
    _engine.reset();
    _resetTimer();
    setState(() {});
  }
  
  void _onSettings() {
    showModalBottomSheet(
      context: context,
      builder: (context) => SettingsSheet(
        currentSize: _engine.size,
        onSizeChanged: (newSize) {
          _engine.initialize(newSize);
          _resetTimer();
          _loadBestScore();
          setState(() {});
        },
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Title
                  const Text(
                    'Puzzle Slider',
                    style: AppTextStyles.h1,
                  ),
                  const SizedBox(height: 32),
                  
                  // Stats bar
                  TopStatsBar(
                    moves: _engine.moves,
                    timeSeconds: _timeSeconds,
                    bestScore: _bestScore,
                  ),
                  const SizedBox(height: 24),
                  
                  // Puzzle board
                  PuzzleBoard(
                    engine: _engine,
                    onTileTap: _onTileTap,
                  ),
                  const SizedBox(height: 24),
                  
                  // Controls
                  BottomControls(
                    onShuffle: _onShuffle,
                    onReset: _onReset,
                    onSettings: _onSettings,
                    boardSize: _engine.size,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WinDialog extends StatelessWidget {
  final int moves;
  final int timeSeconds;
  final VoidCallback onPlayAgain;
  
  const _WinDialog({
    required this.moves,
    required this.timeSeconds,
    required this.onPlayAgain,
  });
  
  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }
  
  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      child: Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: AppColors.winBackground,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.celebration,
              size: 64,
              color: AppColors.primaryButton,
            ),
            const SizedBox(height: 16),
            const Text(
              'You solved it!',
              style: AppTextStyles.h2,
            ),
            const SizedBox(height: 24),
            _StatRow(label: 'Moves', value: moves.toString()),
            const SizedBox(height: 12),
            _StatRow(label: 'Time', value: _formatTime(timeSeconds)),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Close'),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    onPlayAgain();
                  },
                  child: const Text('Play Again'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  final String label;
  final String value;
  
  const _StatRow({
    required this.label,
    required this.value,
  });
  
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.bodyLarge,
        ),
        Text(
          value,
          style: AppTextStyles.statsValue,
        ),
      ],
    );
  }
}
