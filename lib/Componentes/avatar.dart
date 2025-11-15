import 'package:flame/components.dart';
import 'package:flutter/material.dart';

// import 'package:flame/events.dart';
// import 'package:flame/game.dart';

// // ignore: deprecated_member_use
// class Avatar extends PositionComponent with TapCallbacks, HasGameRef<FlameGame> {
//   @override
//   Future<void> onLoad() async {
//     size = Vector2(150, 150);
//     paint = Paint()..color = const Color(0xFF6A1B9A);
//   }

//   @override
//   void onTapDown(TapDownEvent event) {
//     final overlays = gameRef.overlays;
//     const overlayName = 'perfilOverlay';

//     if (overlays.isActive(overlayName)) {
//       overlays.remove(overlayName);
//     } else {
//       overlays.add(overlayName);
//     }
//   }

//   late Paint paint;

//   @override
//   void render(Canvas canvas) {
//     canvas.drawRect(size.toRect(), paint);
//   }
// }


class Avatar extends RectangleComponent {
  final bool jugador;

  Avatar({required this.jugador})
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