import 'package:flutter/material.dart';
import '../models/puzzle_model.dart';

class AnimatedPuzzlePiece extends StatelessWidget {
  final PuzzlePiece piece;
  final VoidCallback? onDragCompleted;
  final bool isTarget;
  final bool isPlaced;
  final double pieceSize; 

  const AnimatedPuzzlePiece({
    super.key,
    required this.piece,
    required this.pieceSize, 
    this.onDragCompleted,
    this.isTarget = false,
    this.isPlaced = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isTarget) {
      return Container(
        width: pieceSize,
        height: pieceSize,
        decoration: BoxDecoration(
          border: Border.all(color: const Color.fromARGB(255, 128, 124, 124), width: 1.5),
          borderRadius: BorderRadius.circular(8),
        ),
      );
    }

    final double fullScaledWidth = pieceSize / piece.width;
    final double fullScaledHeight = pieceSize / piece.height;

    final double offsetX = -piece.left * fullScaledWidth;
    final double offsetY = -piece.top * fullScaledHeight;

    Widget pieceContent = Container(
      width: pieceSize,
      height: pieceSize,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
      ),
      child: ClipRect(
        child: OverflowBox(
          minWidth: fullScaledWidth,
          minHeight: fullScaledHeight,
          maxWidth: fullScaledWidth,
          maxHeight: fullScaledHeight,
          alignment: Alignment.topLeft,
          child: Transform.translate(
            offset: Offset(offsetX, offsetY),
            child: Image.asset(
              piece.imagePath,
              width: fullScaledWidth,
              height: fullScaledHeight,
              fit: BoxFit.fill,
            ),
          ),
        ),
      ),
    );

    if (isPlaced) {
      return pieceContent;
    }

    return Draggable<int>(
      data: piece.id,
      feedback: Material(
        elevation: 6.0,
        borderRadius: BorderRadius.circular(8),
        child: pieceContent,
      ),
      childWhenDragging: Opacity(
        opacity: 0.4,
        child: pieceContent,
      ),
      child: pieceContent,
      onDraggableCanceled: (_, __) => onDragCompleted?.call(),
      onDragCompleted: onDragCompleted,
    );
  }
}
