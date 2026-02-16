import '../models/puzzle_model.dart';

List<PuzzlePiece> generatePuzzlePieces(String imagePath) {
  final List<PuzzlePiece> pieces = [];

  int id = 0;
  for (int row = 0; row < 3; row++) {
    for (int col = 0; col < 3; col++) {
      pieces.add(
        PuzzlePiece(
          id: id,
          imagePath: imagePath, // Se usa la imagen seleccionada
          left: col / 3,
          top: row / 3,
          width: 1 / 3,
          height: 1 / 3,
        ),
      );
      id++;
    }
  }

  pieces.shuffle();
  return pieces;
}
