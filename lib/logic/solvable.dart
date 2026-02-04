/// Solvability checker for N-puzzle
class Solvable {
  /// Check if a puzzle state is solvable
  /// 
  /// Rules:
  /// - For odd N: solvable if inversion count is even
  /// - For even N: solvable if (blankRowFromBottom is even AND inversions is odd)
  ///               OR (blankRowFromBottom is odd AND inversions is even)
  static bool isSolvable(List<int> tiles, int n) {
    if (n < 2) return true;
    
    // Calculate inversion count (ignore 0/empty)
    int inversions = 0;
    for (int i = 0; i < tiles.length; i++) {
      if (tiles[i] == 0) continue;
      for (int j = i + 1; j < tiles.length; j++) {
        if (tiles[j] == 0) continue;
        if (tiles[i] > tiles[j]) {
          inversions++;
        }
      }
    }
    
    if (n % 2 == 1) {
      // Odd N: solvable if inversions is even
      return inversions % 2 == 0;
    } else {
      // Even N: need to check blank row from bottom
      int emptyIndex = tiles.indexOf(0);
      int emptyRow = emptyIndex ~/ n;
      int blankRowFromBottom = n - emptyRow; // 1-indexed from bottom
      
      return (blankRowFromBottom % 2 == 0 && inversions % 2 == 1) ||
             (blankRowFromBottom % 2 == 1 && inversions % 2 == 0);
    }
  }
  
  /// Check if puzzle is in solved state
  static bool isSolved(List<int> tiles) {
    for (int i = 0; i < tiles.length - 1; i++) {
      if (tiles[i] != i + 1) {
        return false;
      }
    }
    return tiles.last == 0;
  }
}
