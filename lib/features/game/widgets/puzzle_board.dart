import 'package:flutter/material.dart';
import '../../../logic/puzzle_engine.dart';
import '../../../theme/colors.dart';

class PuzzleBoard extends StatelessWidget {
  final PuzzleEngine engine;
  final Function(int) onTileTap;
  final double maxWidth;
  
  const PuzzleBoard({
    super.key,
    required this.engine,
    required this.onTileTap,
    this.maxWidth = 420,
  });
  
  @override
  Widget build(BuildContext context) {
    final size = engine.size;
    final tiles = engine.tiles;
    
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth.clamp(0.0, maxWidth);
        final boardSize = availableWidth;
        final tileSize = boardSize / size;
        
        return Container(
          width: boardSize,
          height: boardSize,
          decoration: BoxDecoration(
            color: AppColors.boardBackground,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Stack(
            children: [
              // Render tiles with keys based on tile number for smooth animations
              for (int i = 0; i < tiles.length; i++)
                if (tiles[i] != 0)
                  _AnimatedTile(
                    key: ValueKey(tiles[i]), // Use tile number as key to preserve identity
                    number: tiles[i],
                    index: i,
                    size: size,
                    tileSize: tileSize,
                    onTap: () => onTileTap(i),
                  ),
            ],
          ),
        );
      },
    );
  }
}

class _AnimatedTile extends StatefulWidget {
  final int number;
  final int index;
  final int size;
  final double tileSize;
  final VoidCallback onTap;
  
  const _AnimatedTile({
    super.key,
    required this.number,
    required this.index,
    required this.size,
    required this.tileSize,
    required this.onTap,
  });
  
  @override
  State<_AnimatedTile> createState() => _AnimatedTileState();
}

class _AnimatedTileState extends State<_AnimatedTile> {
  @override
  Widget build(BuildContext context) {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      left: (widget.index % widget.size) * widget.tileSize,
      top: (widget.index ~/ widget.size) * widget.tileSize,
      width: widget.tileSize,
      height: widget.tileSize,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          margin: const EdgeInsets.all(2.0),
          decoration: BoxDecoration(
            color: AppColors.tileBackground,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: AppColors.tileShadow,
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Center(
            child: Text(
              widget.number.toString(),
              style: TextStyle(
                fontSize: widget.tileSize * 0.3,
                fontWeight: FontWeight.bold,
                color: AppColors.tileText,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
