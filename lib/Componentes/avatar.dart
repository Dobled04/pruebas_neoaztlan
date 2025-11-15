import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class Avatar extends PositionComponent {
  final bool jugador;

  Avatar({required this.jugador});

  @override
  Future<void> onLoad() async {
    await super.onLoad();
  }

  @override
  void render(Canvas canvas) {
    // ✅ CORREGIDO: Reemplazar withOpacity con Color.fromRGBO
    final Color colorAvatar = jugador 
        ? const Color.fromRGBO(0, 255, 255, 0.3)   // Cyan para jugador
        : const Color.fromRGBO(0, 255, 255, 0.3);  // Cyan para oponente

    final paint = Paint()
      ..color = colorAvatar
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    canvas.drawRect(size.toRect(), paint);

    final textPainter = TextPainter(
      text: TextSpan(
        text: 'Avatar ${jugador ? 'Jugador' : 'Oponente'}',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(size.x / 2 - textPainter.width / 2, 5),
    );
  }
}