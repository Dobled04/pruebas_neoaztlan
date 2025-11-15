import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class Tonal extends PositionComponent {
  final bool jugador;
  int puntosTonal = 10; // Valor inicial de tonal

  Tonal({required this.jugador});

  @override
  Future<void> onLoad() async {
    await super.onLoad();
  }

  @override
  void render(Canvas canvas) {
    // ✅ CORREGIDO: Reemplazar withOpacity con Color.fromRGBO
    final Color colorTonal = jugador 
        ? const Color.fromRGBO(0, 255, 255, 0.7)   // Verde azulado para jugador
        : const Color.fromRGBO(0, 255, 255, 0.7);  // Verde azulado para oponente

    final paint = Paint()
      ..color = colorTonal
      ..style = PaintingStyle.fill;

    final borderPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    // Dibujar fondo de la barra de tonal
    final fondoPaint = Paint()
      ..color = const Color.fromRGBO(100, 100, 100, 0.5) // Gris semi-transparente
      ..style = PaintingStyle.fill;

    canvas.drawRect(size.toRect(), fondoPaint);
    canvas.drawRect(size.toRect(), borderPaint);

    // Dibujar barra de tonal proporcional
    final anchoTonal = (puntosTonal / 10) * size.x; // Asumiendo 10 como tonal máximo
    final tonalRect = Rect.fromLTWH(0, 0, anchoTonal.clamp(0, size.x), size.y);
    canvas.drawRect(tonalRect, paint);

    // Texto de puntos de tonal
    final textPainter = TextPainter(
      text: TextSpan(
        text: '$puntosTonal',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(size.x / 2 - textPainter.width / 2, size.y / 2 - textPainter.height / 2),
    );

    // Texto identificador
    final labelPainter = TextPainter(
      text: TextSpan(
        text: 'Tonal ${jugador ? 'Jugador' : 'Oponente'}',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 8,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    labelPainter.layout();
    labelPainter.paint(
      canvas,
      const Offset(2, 2), // Posición en la esquina superior izquierda
    );
  }

  // Método para actualizar el tonal
  void actualizarTonal(int nuevoTonal) {
    puntosTonal = nuevoTonal;
  }

  // Método para reducir tonal
  void reducirTonal(int cantidad) {
    puntosTonal = (puntosTonal - cantidad).clamp(0, 10); // Mínimo 0, máximo 10
  }

  // Método para aumentar tonal
  void aumentarTonal(int cantidad) {
    puntosTonal = (puntosTonal + cantidad).clamp(0, 10);
  }

  // Verificar si tiene tonal
  bool get tieneTonal => puntosTonal > 0;
}