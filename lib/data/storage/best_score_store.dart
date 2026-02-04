import 'package:shared_preferences/shared_preferences.dart';

class BestScoreStore {
  static const String _prefixMoves = 'bestMoves_';
  static const String _prefixTime = 'bestTime_';
  
  Future<void> saveBestScore(int boardSize, int moves, int timeSeconds) async {
    final prefs = await SharedPreferences.getInstance();
    final movesKey = '$_prefixMoves$boardSize';
    final timeKey = '$_prefixTime$boardSize';
    
    final currentBestMoves = prefs.getInt(movesKey);
    final currentBestTime = prefs.getInt(timeKey);
    
    bool shouldUpdate = false;
    
    if (currentBestMoves == null) {
      // First score
      shouldUpdate = true;
    } else if (moves < currentBestMoves) {
      // Better moves
      shouldUpdate = true;
    } else if (moves == currentBestMoves && currentBestTime != null) {
      // Same moves, check time
      if (timeSeconds < currentBestTime) {
        shouldUpdate = true;
      }
    }
    
    if (shouldUpdate) {
      await prefs.setInt(movesKey, moves);
      await prefs.setInt(timeKey, timeSeconds);
    }
  }
  
  Future<Map<String, int?>> getBestScore(int boardSize) async {
    final prefs = await SharedPreferences.getInstance();
    final movesKey = '$_prefixMoves$boardSize';
    final timeKey = '$_prefixTime$boardSize';
    
    return {
      'moves': prefs.getInt(movesKey),
      'time': prefs.getInt(timeKey),
    };
  }
  
  Future<void> clearBestScore(int boardSize) async {
    final prefs = await SharedPreferences.getInstance();
    final movesKey = '$_prefixMoves$boardSize';
    final timeKey = '$_prefixTime$boardSize';
    
    await prefs.remove(movesKey);
    await prefs.remove(timeKey);
  }
}
