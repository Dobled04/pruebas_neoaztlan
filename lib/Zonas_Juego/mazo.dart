import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class Mazo extends PositionComponent {
  final bool jugador;

  Mazo({required this.jugador});

  @override
  Future<void> onLoad() async {
    await super.onLoad();
  }

  @override
  void render(Canvas canvas) {
    // ✅ CORREGIDO: Diferentes colores sin usar withOpacity
    final Color colorMazo = jugador 
        ? const Color.fromRGBO(139, 69, 19, 0.5)   // Brown jugador
        : const Color.fromRGBO(101, 67, 33, 0.5);  // Brown oponente

    final paint = Paint()
      ..color = colorMazo
      ..style = PaintingStyle.fill;

    final borderPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    canvas.drawRect(size.toRect(), paint);
    canvas.drawRect(size.toRect(), borderPaint);

    // Texto identificador
    final textPainter = TextPainter(
      text: TextSpan(
        text: 'Mazo ${jugador ? 'Jugador' : 'Oponente'}',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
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
  }
}