import 'package:flutter/material.dart';

class InstructionsScreen extends StatelessWidget {
  const InstructionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Instrucciones'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [

                Text(
                  '¿Cómo jugar?',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 20),

                Text(
                  '1. Selecciona una imagen del rompecabezas.\n\n'
                  '2. Arrastra las piezas hacia la cuadrícula.\n\n'
                  '3. Cada pieza solo puede colocarse en su posición correcta.\n\n'
                  '4. Completa el rompecabezas antes de que el tiempo se agote.\n\n'
                  '5. Si el tiempo llega a 0, perderás la partida.\n\n'
                  '6. Puedes reiniciar el juego o cambiar la imagen en cualquier momento.',
                  style: TextStyle(fontSize: 16),
                ),

                SizedBox(height: 30),

                Text(
                  'Objetivo',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 10),

                Text(
                  'Armar correctamente la imagen antes de que termine el temporizador.',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
