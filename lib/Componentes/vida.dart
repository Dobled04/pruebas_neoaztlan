import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class Vida extends RectangleComponent {
  final bool jugador;

  Vida({required this.jugador})
      : super(paint: Paint()..color = Colors.transparent);

  @override
  bool get debugMode => true;
  // void render(Canvas canvas) {
  //   super.render(canvas);

  //   // Se activa esto para ver visualmente las zonas
  //   final borde = Paint()
  //     ..color = jugador ? Colors.greenAccent : Colors.redAccent
  //     ..style = PaintingStyle.stroke
  //     ..strokeWidth = 2;

  //   canvas.drawRect(size.toRect(), borde);
  // }

}