import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';
import 'package:neoaztlan/Componentes/carta.dart';

class Altar extends PositionComponent with DragCallbacks {
  final bool jugador;
  final List<Carta> cartasEnAltar = [];

  Altar({required this.jugador});

  @override
  Future<void> onLoad() async {
    await super.onLoad();
  }

  @override
  void render(Canvas canvas) {
    const Color colorAltar = Color.fromRGBO(128, 0, 128, 0.3);

    final paint = Paint()
      ..color = colorAltar
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    canvas.drawRect(size.toRect(), paint);

    final textPainter = TextPainter(
      text: TextSpan(
        text: 'Altar ${jugador ? 'Jugador' : 'Oponente'}',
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
    super.onDragUpdate(event);
  }

  @override
  void onDragEnd(DragEndEvent event) {
    super.onDragEnd(event);
  }

  bool cartaEstaDentro(Carta carta) {
    return toRect().contains(carta.position.toOffset());
  }

  void agregarCarta(Carta carta) {
    if (!cartasEnAltar.contains(carta)) {
      cartasEnAltar.add(carta);
      _reorganizarCartas();
    }
  }

  void _reorganizarCartas() {
    if (cartasEnAltar.isEmpty) return;

    final espacio = size.x / (cartasEnAltar.length + 1);
    for (int i = 0; i < cartasEnAltar.length; i++) {
      cartasEnAltar[i].position = Vector2(
        position.x + (i + 1) * espacio,
        position.y + size.y / 2,
      );
    }
  }

  void removerCarta(Carta carta) {
    cartasEnAltar.remove(carta);
    _reorganizarCartas();
  }
}