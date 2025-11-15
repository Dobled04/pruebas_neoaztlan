import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:neoaztlan/Game/tablero.dart';

void main() {
   runApp(
    GameWidget(
      game: Tablero(),
    ),
  );
}