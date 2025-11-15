import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:neoaztlan/Componentes/carta.dart';
import 'package:neoaztlan/Componentes/placeholder_carta.dart';
import 'package:neoaztlan/Zonas_Juego/mazo.dart';
import 'package:neoaztlan/Zonas_Juego/zona_batalla.dart';

class Tablero extends FlameGame {
  SpriteComponent? fondo;
  final List<PositionComponent> zonas = [];
  final List<PlaceholderCarta> placeholders = [];

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Cargar el sprite de fondo
    final sprite = await loadSprite('Fondo_02.jpeg');
    fondo = SpriteComponent(
      sprite: sprite,
      size: size,
      position: Vector2.zero(),
    );

    add(fondo!);

    _crearZonas();
    _crearPlaceholders();
    _reacomodarZonas(size);
    _agregarCartasDePrueba();
    
    // Mostrar todos los placeholders al inicio
    _mostrarTodosLosPlaceholders();
  }

  void _crearZonas() {
    // Usamos solo las zonas que existen actualmente
    final mazoJugador = Mazo(jugador: true);
    final mazoOponente = Mazo(jugador: false);
    final zonaBatalla = ZonaBatalla();

    zonas.addAll([
      mazoJugador,
      mazoOponente,
      zonaBatalla,
    ]);
    addAll(zonas);
  }

  void _crearPlaceholders() {
    placeholders.clear();

    // Placeholders para ZonaBatalla (8 slots) - 4 para jugador, 4 para oponente
    for (int i = 0; i < 8; i++) {
      final bool esJugador = i < 4;
      placeholders.add(PlaceholderCarta(
        tipoZona: 'zona_batalla',
        indice: i,
        color: esJugador 
            ? const Color.fromRGBO(0, 0, 255, 0.3)  // Azul para jugador
            : const Color.fromRGBO(255, 0, 0, 0.3), // Rojo para oponente
      ));
    }

    // Agregar todos los placeholders al juego
    addAll(placeholders);
  }

  void _agregarCartasDePrueba() {
    // Añadir cartas de prueba
    final cartaGuerrero = CartaGuerrero(position: Vector2(300, 300));
    add(cartaGuerrero);

    final cartaDios = CartaDios(position: Vector2(50, 50));
    add(cartaDios);

    final cartaLeyenda = CartaLeyenda(position: Vector2(100, 200));
    add(cartaLeyenda);

    final cartaMito = CartaMito(position: Vector2(400, 300));
    add(cartaMito);

    final guerrero2 = CartaGuerrero(position: Vector2(500, 400));
    add(guerrero2);
  }

  void _reacomodarZonas(Vector2 canvasSize) {
    final ancho = canvasSize.x;
    final alto = canvasSize.y;

    for (final zona in zonas) {
      if (zona is Mazo) {
        if (zona.jugador) {
          zona.position = Vector2(ancho * 0.3, alto * 0.91);
          zona.size = Vector2(ancho * 0.405, alto * 0.09);
        } else {
          zona.position = Vector2(ancho * 0.325, alto * 0.0);
          zona.size = Vector2(ancho * 0.405, alto * 0.054);
        }
      } else if (zona is ZonaBatalla) {
        // Posicionamos la zona de batalla en el centro
        zona.position = Vector2(ancho * 0.2, alto * 0.3);
        zona.size = Vector2(ancho * 0.6, alto * 0.4);
        // ✅ CORREGIDO: Llamar directamente a reacomodar sin hasLoaded
        zona.reacomodar();
      }
    }

    _reacomodarPlaceholders(ancho, alto);
  }

  void _reacomodarPlaceholders(double ancho, double alto) {
    final zonaBatalla = zonas.whereType<ZonaBatalla>().firstOrNull;
    if (zonaBatalla == null) return;

    for (final placeholder in placeholders) {
      if (placeholder.tipoZona == 'zona_batalla') {
        placeholder.size = Vector2(60, 90);
        
        // Usamos la misma lógica de posicionamiento que ZonaBatalla
        final isPortrait = zonaBatalla.size.y > zonaBatalla.size.x;
        double cartaWidth = 0;
        double cartaHeight = 0;
        double espacio = 0;

        if (isPortrait) { 
          // Horizontal
          cartaWidth = zonaBatalla.size.x / 3;   
          cartaHeight = zonaBatalla.size.y / 5; 
          espacio = (zonaBatalla.size.y - (4 * cartaHeight)) / 5;
          
          // Jugador (índices 0-3)
          if (placeholder.indice < 4) {
            final i = placeholder.indice;
            final y = espacio * (i + 1) + cartaHeight * i;
            final x = zonaBatalla.size.x / 2 + (zonaBatalla.size.x - cartaWidth) / 8;
            placeholder.position = Vector2(
              zonaBatalla.position.x + x,
              zonaBatalla.position.y + y
            );
          } 
          // Oponente (índices 4-7)
          else {
            final i = placeholder.indice - 4;
            final y = espacio * (i + 1) + cartaHeight * i;
            final x = (zonaBatalla.size.x - cartaWidth) / 8;
            placeholder.position = Vector2(
              zonaBatalla.position.x + x,
              zonaBatalla.position.y + y
            );
          }
        } else {
          // Vertical
          cartaWidth = zonaBatalla.size.x / 5; 
          cartaHeight = zonaBatalla.size.y / 3;
          espacio = (zonaBatalla.size.x - (4 * cartaWidth)) / 5;
          
          // Jugador (índices 0-3)
          if (placeholder.indice < 4) {
            final i = placeholder.indice;
            final x = espacio * (i + 1) + cartaWidth * i;
            final y = zonaBatalla.size.y / 2 + (zonaBatalla.size.y - cartaHeight) / 8;
            placeholder.position = Vector2(
              zonaBatalla.position.x + x,
              zonaBatalla.position.y + y
            );
          } 
          // Oponente (índices 4-7)
          else {
            final i = placeholder.indice - 4;
            final x = espacio * (i + 1) + cartaWidth * i;
            final y = (zonaBatalla.size.y - cartaHeight) / 8;
            placeholder.position = Vector2(
              zonaBatalla.position.x + x,
              zonaBatalla.position.y + y
            );
          }
        }
      }
    }
  }

  void _mostrarTodosLosPlaceholders() {
    for (final placeholder in placeholders) {
      placeholder.mostrar();
    }
  }

  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);
    if (fondo != null) {
      fondo!.size = size;
    }
    _reacomodarZonas(size);
  }

  // Métodos públicos para controlar placeholders
  void mostrarPlaceholders(String tipoZona) {
    for (final placeholder in placeholders) {
      if (placeholder.tipoZona == tipoZona) {
        placeholder.mostrar();
      }
    }
  }

  void ocultarPlaceholders(String tipoZona) {
    for (final placeholder in placeholders) {
      if (placeholder.tipoZona == tipoZona) {
        placeholder.ocultar();
      }
    }
  }

  void togglePlaceholders(String tipoZona) {
    for (final placeholder in placeholders) {
      if (placeholder.tipoZona == tipoZona) {
        if (placeholder.isVisible) {
          placeholder.ocultar();
        } else {
          placeholder.mostrar();
        }
      }
    }
  }

  // Método para encontrar placeholder vacío en una zona
  PlaceholderCarta? encontrarPlaceholderVacio(String tipoZona) {
    for (final placeholder in placeholders) {
      if (placeholder.tipoZona == tipoZona && placeholder.isVisible) {
        // Verificar si este placeholder está ocupado
        bool ocupado = false;
        for (final carta in children.whereType<Carta>()) {
          final distancia = (carta.position - placeholder.position).length;
          if (distancia < 30) { // Si una carta está cerca, está ocupado
            ocupado = true;
            break;
          }
        }
        if (!ocupado) {
          return placeholder;
        }
      }
    }
    return null;
  }
}