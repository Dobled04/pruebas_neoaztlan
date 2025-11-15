import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class Vida extends PositionComponent {
  final bool jugador;
  int puntosVida = 20; // Valor inicial de vida

  Vida({required this.jugador});

  @override
  Future<void> onLoad() async {
    await super.onLoad();
  }

  @override
  void render(Canvas canvas) {
    // ✅ CORREGIDO: Usar Color.fromRGBO en lugar de withOpacity
    final Color colorVida = jugador 
        ? const Color.fromRGBO(0, 255, 0, 0.7)   // Verde para jugador
        : const Color.fromRGBO(255, 0, 0, 0.7);  // Rojo para oponente

    final paint = Paint()
      ..color = colorVida
      ..style = PaintingStyle.fill;

    final borderPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    // Dibujar fondo de la barra de vida
    final fondoPaint = Paint()
      ..color = const Color.fromRGBO(100, 100, 100, 0.5) // Gris semi-transparente
      ..style = PaintingStyle.fill;

    canvas.drawRect(size.toRect(), fondoPaint);
    canvas.drawRect(size.toRect(), borderPaint);

    // Dibujar barra de vida proporcional
    final anchoVida = (puntosVida / 20) * size.x; // Asumiendo 20 como vida máxima
    final vidaRect = Rect.fromLTWH(0, 0, anchoVida.clamp(0, size.x), size.y);
    canvas.drawRect(vidaRect, paint);

    // ✅ CORREGIDO: Usar const en TextSpan y TextStyle
    final textPainter = TextPainter(
      text: const TextSpan(
        text: '20', // Este valor será actualizado dinámicamente
        style: TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    
    // Actualizar el texto con los puntos de vida actuales
    textPainter.text = TextSpan(
      text: '$puntosVida',
      style: const TextStyle(
        color: Colors.white,
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),
    );
    
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(size.x / 2 - textPainter.width / 2, size.y / 2 - textPainter.height / 2),
    );

    // ✅ CORREGIDO: Texto identificador con const
    final labelText = 'Vida ${jugador ? 'Jugador' : 'Oponente'}';
    final labelPainter = TextPainter(
      text: TextSpan(
        text: labelText,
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
      const Offset(2, 2), // ✅ CORREGIDO: Offset constante
    );
  }

  // Método para actualizar la vida
  void actualizarVida(int nuevaVida) {
    puntosVida = nuevaVida;
  }

  // Método para reducir vida
  void reducirVida(int danio) {
    puntosVida = (puntosVida - danio).clamp(0, 20); // Mínimo 0, máximo 20
  }

  // Método para aumentar vida
  void aumentarVida(int curacion) {
    puntosVida = (puntosVida + curacion).clamp(0, 20);
  }

  // Verificar si está vivo
  bool get estaVivo => puntosVida > 0;
}