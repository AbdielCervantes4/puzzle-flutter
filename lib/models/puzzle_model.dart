class PuzzlePiece {
  final int id;
  final String imagePath;
  final double left;
  final double top;
  final double width;
  final double height;

  bool isPlaced; 

  PuzzlePiece({
    required this.id,
    required this.imagePath,
    required this.left,
    required this.top,
    required this.width,
    required this.height,
    this.isPlaced = false,
  });
}