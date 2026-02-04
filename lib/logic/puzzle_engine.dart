import 'dart:math';
import 'solvable.dart';

/// Puzzle engine that manages game state and logic
class PuzzleEngine {
  List<int> _tiles = [];
  int _size = 4;
  int _moves = 0;
  bool _isWon = false;
  
  List<int> get tiles => List.unmodifiable(_tiles);
  int get size => _size;
  int get moves => _moves;
  bool get isWon => _isWon;
  
  /// Initialize puzzle with given size
  void initialize(int size) {
    _size = size;
    _moves = 0;
    _isWon = false;
    _generateSolvedState();
  }
  
  /// Generate solved state
  void _generateSolvedState() {
    _tiles = List.generate(_size * _size, (index) => index + 1);
    _tiles[_tiles.length - 1] = 0; // Last tile is empty
  }
  
  /// Shuffle tiles to create a solvable puzzle
  void shuffle() {
    _moves = 0;
    _isWon = false;
    
    final random = Random();
    int attempts = 0;
    const maxAttempts = 10000;
    
    do {
      // Generate random permutation
      _tiles = List.generate(_size * _size, (index) => index);
      _tiles.shuffle(random);
      
      attempts++;
      if (attempts >= maxAttempts) {
        // Fallback: use a known solvable state
        _generateSolvedState();
        // Make a few random valid moves
        for (int i = 0; i < 100; i++) {
          final validMoves = _getValidMoves();
          if (validMoves.isNotEmpty) {
            final move = validMoves[random.nextInt(validMoves.length)];
            _swapTiles(move, _tiles.indexOf(0));
          }
        }
        break;
      }
    } while (!Solvable.isSolvable(_tiles, _size) || Solvable.isSolved(_tiles));
  }
  
  /// Get valid move indices (tiles that can move to empty spot)
  List<int> _getValidMoves() {
    final emptyIndex = _tiles.indexOf(0);
    final emptyRow = emptyIndex ~/ _size;
    final emptyCol = emptyIndex % _size;
    
    List<int> validMoves = [];
    
    // Check all four directions
    final directions = [
      [-1, 0], // Up
      [1, 0],  // Down
      [0, -1], // Left
      [0, 1],  // Right
    ];
    
    for (final dir in directions) {
      final newRow = emptyRow + dir[0];
      final newCol = emptyCol + dir[1];
      
      if (newRow >= 0 && newRow < _size && newCol >= 0 && newCol < _size) {
        final index = newRow * _size + newCol;
        validMoves.add(index);
      }
    }
    
    return validMoves;
  }
  
  /// Try to move a tile at the given index
  /// Returns true if move was successful
  bool moveTile(int tileIndex) {
    if (_isWon || tileIndex < 0 || tileIndex >= _tiles.length) {
      return false;
    }
    
    if (_tiles[tileIndex] == 0) {
      return false; // Can't move empty tile
    }
    
    final emptyIndex = _tiles.indexOf(0);
    
    // Check if tile is adjacent to empty
    if (!_isAdjacent(tileIndex, emptyIndex)) {
      return false;
    }
    
    // Swap tiles
    _swapTiles(tileIndex, emptyIndex);
    _moves++;
    
    // Check win condition
    _isWon = Solvable.isSolved(_tiles);
    
    return true;
  }
  
  /// Check if two indices are adjacent
  bool _isAdjacent(int index1, int index2) {
    final row1 = index1 ~/ _size;
    final col1 = index1 % _size;
    final row2 = index2 ~/ _size;
    final col2 = index2 % _size;
    
    final rowDiff = (row1 - row2).abs();
    final colDiff = (col1 - col2).abs();
    
    return (rowDiff == 1 && colDiff == 0) || (rowDiff == 0 && colDiff == 1);
  }
  
  /// Swap two tiles
  void _swapTiles(int index1, int index2) {
    final temp = _tiles[index1];
    _tiles[index1] = _tiles[index2];
    _tiles[index2] = temp;
  }
  
  /// Reset to solved state
  void reset() {
    _moves = 0;
    _isWon = false;
    _generateSolvedState();
  }
}
