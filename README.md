# puzzle

Aplicación desarrollada en Flutter que implementa un juego de rompecabezas con temporizador, selección de imagen y soporte para orientación vertical y horizontal.

## Getting Started

Este proyecto consiste en un rompecabezas 3x3 donde el usuario debe arrastrar las piezas hacia su posición correcta antes de que el tiempo se agote.

La aplicación incluye:

- Pantalla de inicio
- Pantalla de juego
- Pantalla de instrucciones
- Temporizador con cuenta regresiva de 60 segundos
- Indicador visual cuando quedan menos de 10 segundos
- Selección entre tres imágenes diferentes
- Reinicio del juego
- Adaptación automática a modo vertical y horizontal

El proyecto está organizado en distintas carpetas:

- models → Contiene el modelo PuzzlePiece
- utils → Generación y mezcla de piezas
- widgets → Widget reutilizable para las piezas del rompecabezas
- screens → Pantallas principales (Inicio, Juego, Instrucciones)

Se utilizaron las siguientes tecnologías y widgets:

- Flutter y Dart
- StatefulWidget y StatelessWidget
- Navigator para navegación entre pantallas
- Draggable y DragTarget para la mecánica de arrastrar piezas
- GridView para la cuadrícula
- LayoutBuilder y OrientationBuilder para diseño adaptable
- Timer para la cuenta regresiva
- AlertDialog para mensajes de victoria y derrota
- CircularProgressIndicator para mostrar el tiempo restante

Para ejecutar el proyecto:

flutter pub get
flutter run

Para más información sobre Flutter, puedes consultar la documentación oficial:

- https://docs.flutter.dev/
