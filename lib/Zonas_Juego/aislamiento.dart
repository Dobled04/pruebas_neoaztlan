import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';
import 'package:neoaztlan/Componentes/carta.dart';

class Aislamiento extends PositionComponent with DragCallbacks {
  final bool jugador;
  final List<Carta> cartasEnAislamiento = [];

  Aislamiento({required this.jugador});

  @override
  Future<void> onLoad() async {
    await super.onLoad();
  }

  @override
  void render(Canvas canvas) {
    const Color colorAislamiento = Color.fromRGBO(255, 165, 0, 0.3);

    final paint = Paint()
      ..color = colorAislamiento
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    canvas.drawRect(size.toRect(), paint);

    final textPainter = TextPainter(
      text: TextSpan(
        text: 'Aislamiento ${jugador ? 'Jugador' : 'Oponente'}',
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

  @override
  void onDragUpdate(DragUpdateEvent event) {
    // ✅ CORREGIDO: Para Flame 1.32.0, no usar draggable
    // La lógica de drag se manejará en las cartas directamente
    super.onDragUpdate(event);
  }

  @override
  void onDragEnd(DragEndEvent event) {
    // ✅ CORREGIDO: Para Flame 1.32.0, no usar draggable
    // La lógica de drag se manejará en las cartas directamente
    super.onDragEnd(event);
  }

  // Método para verificar si una carta está dentro de esta zona
  bool cartaEstaDentro(Carta carta) {
    return toRect().contains(carta.position.toOffset());
  }

  void agregarCarta(Carta carta) {
    if (!cartasEnAislamiento.contains(carta)) {
      cartasEnAislamiento.add(carta);
      _reorganizarCartas();
    }
  }

  void _reorganizarCartas() {
    if (cartasEnAislamiento.isEmpty) return;

    final espacio = size.x / (cartasEnAislamiento.length + 1);
    for (int i = 0; i < cartasEnAislamiento.length; i++) {
      cartasEnAislamiento[i].position = Vector2(
        position.x + (i + 1) * espacio,
        position.y + size.y / 2,
      );
    }
  }

  void removerCarta(Carta carta) {
    cartasEnAislamiento.remove(carta);
    _reorganizarCartas();
  }
}