import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class PlaceholderCarta extends PositionComponent {
  final String tipoZona;
  final int indice;
  final Color color;
  final bool esCuadrado;
  
  bool isVisible = false;

  PlaceholderCarta({
    required this.tipoZona,
    required this.indice,
    required this.color,
    this.esCuadrado = false,
  });

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    isVisible = false;
    anchor = Anchor.center;
  }

  @override
  void render(Canvas canvas) {
    if (!isVisible) return;

    final fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final borderPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    if (esCuadrado) {
      canvas.drawRect(size.toRect(), fillPaint);
      canvas.drawRect(size.toRect(), borderPaint);
    } else {
      canvas.drawRect(size.toRect(), fillPaint);
      canvas.drawRect(size.toRect(), borderPaint);

      final linePaint = Paint()
        ..color = Color.fromRGBO(255, 255, 255, 0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5;

      canvas.drawLine(Offset(0, 0), Offset(size.x, size.y), linePaint);
      canvas.drawLine(Offset(size.x, 0), Offset(0, size.y), linePaint);

      final textPainter = TextPainter(
        text: TextSpan(
          text: '${indice + 1}',
          style: TextStyle(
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

  void mostrar() {
    isVisible = true;
  }

  void ocultar() {
    isVisible = false;
  }
}