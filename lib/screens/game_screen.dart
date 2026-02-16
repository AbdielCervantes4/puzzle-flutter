import 'package:flutter/material.dart';
import 'package:puzzle/widgets/animated_puzzle_piece.dart';
import '../models/puzzle_model.dart';
import '../utils/load_puzzle.dart';
import 'dart:async';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late List<PuzzlePiece> piezas;
  List<int?> piezasColocadas = [];
  bool estaComprobado = false;
  Timer? tiempo;
  int segundosRestantes = 60;
  bool juegoTerminado = false;
  bool parpadeo = false;
  String imagenActual = 'assets/images/puzzle1.png';

  @override
  void initState() {
    super.initState();
    resetGame();
  }

  void startTimer() {
    tiempo = Timer.periodic(const Duration(seconds: 1), (tiempo) {
      if (segundosRestantes > 0) {
        setState(() {
          segundosRestantes--;
          if (segundosRestantes <= 10) {
            parpadeo = !parpadeo; // efecto de parpadeo
          }
        });
      } else {
        tiempo.cancel();
        _showGameOverDialog();
      }
    });
  }

  void stopTimer() {
    tiempo?.cancel();
  }

  void checkForCompletion() {
    if (piezasColocadas.every((id) => id != null) &&
        piezasColocadas.asMap().entries.every((e) => e.value == e.key)) {
      juegoTerminado = true;
      stopTimer();

      Future.delayed(const Duration(milliseconds: 500), () {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('¡Puzzle completado!'),
            content: Text(
              '¡Lo lograste con $segundosRestantes segundos restantes!',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  resetGame();
                },
                child: const Text('Reiniciar'),
              ),
            ],
          ),
        );
      });
    }
  }

  void _showGameOverDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('⏰ Tiempo agotado'),
        content: const Text('No completaste el rompecabezas a tiempo.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              resetGame();
            },
            child: const Text('Reintentar'),
          ),
        ],
      ),
    );
  }

  Widget buildPuzzleBoard(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final paddingHorizontal = 16.0;
        final paddingVertical = 16.0;
        final availableWidth =
            constraints.maxWidth - (paddingHorizontal * 2);
        final availableHeight =
            constraints.maxHeight - (paddingVertical * 2);
        // Se calcula tamaño máximo por ancho
        final sizeByWidth = availableWidth / 3;
        // Se resta los espacios fijos (16 del top row + 32 separación)
        final fixedHeight = 48.0;
        // Altura disponible real para las 4 filas
        final sizeByHeight = (availableHeight - fixedHeight) / 4;
        final pieceSize = sizeByWidth < sizeByHeight
            ? sizeByWidth
            : sizeByHeight;
        final gridWidth = pieceSize * 3;
        final unplaced = piezas.where((p) => !p.isPlaced).toList();

        return Padding(
          padding:
              EdgeInsets.symmetric(horizontal: paddingHorizontal),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Piezas desordenadas (fila horizontal)
              SizedBox(
                height: pieceSize + 16,
                width: gridWidth,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: unplaced.length < 4
                        ? MainAxisAlignment.center
                        : MainAxisAlignment.start,
                    children: unplaced.map((piece) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: SizedBox(
                          width: pieceSize,
                          height: pieceSize,
                          child: AnimatedPuzzlePiece(
                            piece: piece,
                            pieceSize: pieceSize,
                            onDragCompleted: () =>
                                setState(() {}),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Cuadrícula 3x3
              SizedBox(
                width: gridWidth,
                child: GridView.builder(
                  shrinkWrap: true,
                  physics:
                      const NeverScrollableScrollPhysics(),
                  itemCount: 9,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 0,
                    mainAxisSpacing: 0,
                    childAspectRatio: 1.0,
                  ),
                  itemBuilder: (context, index) {
                    final placedId =
                        piezasColocadas.length > index
                            ? piezasColocadas[index]
                            : null;

                    if (placedId != null) {
                      final piece = piezas
                          .firstWhere((p) => p.id == placedId);

                      return SizedBox(
                        width: pieceSize,
                        height: pieceSize,
                        child: AnimatedPuzzlePiece(
                          piece: piece,
                          pieceSize: pieceSize,
                          isPlaced: true,
                        ),
                      );
                    }

                    return DragTarget<int>(
                      onWillAccept: (id) =>
                          piezasColocadas[index] == null &&
                          id == index,
                      onAccept: (id) {
                        setState(() {
                          piezasColocadas[index] = id;
                          piezas
                              .firstWhere(
                                  (p) => p.id == id)
                              .isPlaced = true;
                        });
                        checkForCompletion();
                      },
                      builder: (context, candidates,
                          rejects) {
                        return SizedBox(
                          width: pieceSize,
                          height: pieceSize,
                          child: AnimatedPuzzlePiece(
                            pieceSize: pieceSize,
                            piece: PuzzlePiece(
                              id: index,
                              imagePath: '',
                              left: 0,
                              top: 0,
                              width: 0,
                              height: 0,
                            ),
                            isTarget: true,
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }


  Widget buildTimer() {
    double progreso = segundosRestantes / 60;

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: SizedBox(
        width: 130,
        height: 130,
        child: Stack(
          alignment: Alignment.center,
          children: [
            CircularProgressIndicator(
              value: progreso,
              strokeWidth: 50,
              backgroundColor: Colors.grey.shade300,
              valueColor: AlwaysStoppedAnimation<Color>(
                segundosRestantes <= 10
                    ? (parpadeo ? Colors.red : Colors.transparent)
                    : const Color.fromARGB(255, 0, 247, 33),
              ),
            ),
            Text(
              segundosRestantes.toString(),
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: segundosRestantes <= 10
                    ? (parpadeo ? const Color.fromARGB(255, 0, 0, 0) : Colors.black)
                    : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void resetGame() {
    tiempo?.cancel();
    setState(() {
      piezas = generatePuzzlePieces(imagenActual);
      piezasColocadas = List<int?>.filled(piezas.length, null);
      for (var piece in piezas) {
        piece.isPlaced = false;
      }
      segundosRestantes = 60;
      juegoTerminado = false;
    });
    startTimer();
  }

  void _selectImage() async {
    final selected = await showDialog<String>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Selecciona una imagen'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('Rompecabezas 1'),
              onTap: () => Navigator.pop(context, 'assets/images/puzzle1.png'),
            ),
            ListTile(
              title: const Text('Rompecabezas 2'),
              onTap: () => Navigator.pop(context, 'assets/images/puzzle2.png'),
            ),
            ListTile(
              title: const Text('Rompecabezas 3'),
              onTap: () => Navigator.pop(context, 'assets/images/puzzle3.png'),
            ),
          ],
        ),
      ),
    );

    if (selected != null) {
      setState(() {
        imagenActual = selected;
      });
      resetGame();
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MiPuzzle'),
        actions: [
          IconButton(
            icon: const Icon(Icons.image),
            onPressed: _selectImage,
            tooltip: 'Cambiar imagen',
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: resetGame,
            tooltip: 'Reiniciar juego',
          ),
        ],
      ),
      body: SafeArea(
      child: OrientationBuilder(
        builder: (context, orientation) {
          if (orientation == Orientation.portrait) {
            // Vertical
            return Column(
              children: [
                buildTimer(),
                Expanded(
                  child: Center(
                    child: buildPuzzleBoard(context),
                  ),
                ),
              ],
            );
          } else {
              // Horizontal
              return Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Center(
                      child: buildPuzzleBoard(context),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Center(
                      child: buildTimer(),
                    ),
                  ),
                ],
              );
            }
        },
      ),
    ),

    );
  }

  @override
  void dispose() {
    tiempo?.cancel();
    super.dispose();
  }
}