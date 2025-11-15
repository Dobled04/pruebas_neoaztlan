import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class Aislamiento extends RectangleComponent {
  final bool jugador;

  Aislamiento({required this.jugador})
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

  // Aqui empezar la logica de la zona de campocuando se ingrese una carta
  void alEntrarCarta() {
    
  }
}