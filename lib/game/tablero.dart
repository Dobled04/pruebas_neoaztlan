import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:neoaztlan/Componentes/avatar.dart';
import 'package:neoaztlan/Componentes/carta.dart';
import 'package:neoaztlan/Zonas_Juego/campo.dart';
import 'package:neoaztlan/Zonas_Juego/altar.dart';
import 'package:neoaztlan/Zonas_Juego/inframundo.dart';
import 'package:neoaztlan/Zonas_Juego/destierro.dart';
import 'package:neoaztlan/Zonas_Juego/aislamiento.dart';
import 'package:neoaztlan/Zonas_Juego/mazo.dart';
import 'package:neoaztlan/Componentes/vida.dart';
import 'package:neoaztlan/Componentes/tonal.dart';

class Tablero extends FlameGame {
  SpriteComponent? fondo; // Componente para el fondo
  final List<PositionComponent> zonas = [];

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Cargar el sprite de fondo
    final sprite = await loadSprite('Fondo_02.jpeg');
    fondo = SpriteComponent(
      sprite: sprite,
      size: size, // ocupa toda la pantalla
      position: Vector2.zero(),
    );

    add(fondo!);

    _crearZonas();
    // Acomodar al tamaño actual
    _reacomodarZonas(size);

    //añadir una carta al tablero
    final cartaArrastrableDePrueba = CartaGuerrero(position: Vector2(300, 300));
    add(cartaArrastrableDePrueba);

    final dios = CartaDios(position: Vector2(50, 50));
    add(dios);

    final leyenda = CartaLeyenda(position: Vector2(100, 200));
    add(leyenda);
  }

  void _crearZonas() {
    // Campo (jugador y oponente)
    final campoJugador = Campo(jugador: true);
    final campoOponente = Campo(jugador: false);

    // Zona Altar
    final altarJugador = Altar(jugador: true);
    final altarOponente = Altar(jugador: false);

    // Zona Inframundos
    final inframundosJugador = Inframundo(jugador: true);
    final inframundosOponente = Inframundo(jugador: false);

    // Zona Destierro
    final destierroJugador = Destierro(jugador: true);
    final destierroOponente = Destierro(jugador: false);

    // Zona Aislamiento
    final aislamientoJugador = Aislamiento(jugador: true);
    final aislamientoOponente = Aislamiento(jugador: false);

    // Zona Mazo
    final mazoJugador = Mazo(jugador: true);
    final mazoOponente = Mazo(jugador: false);

    //Vida
    final vidaJugador = Vida(jugador: true);
    final vidaOponente = Vida(jugador: false);

    // Avatar
    final avatarJugador = Avatar(jugador: true);
    final avatarOponente = Avatar(jugador: false);

    //Tonal
    final tonalJugador = Tonal(jugador: true);
    final tonalOponente = Tonal(jugador: false);

    zonas.addAll([
      campoJugador,
      campoOponente,
      altarJugador,
      altarOponente,
      inframundosJugador,
      inframundosOponente,
      destierroJugador,
      destierroOponente,
      aislamientoJugador,
      aislamientoOponente,
      mazoJugador,
      mazoOponente,
      vidaJugador,
      vidaOponente,
      avatarJugador,
      avatarOponente,
      tonalJugador,
      tonalOponente
    ]);
    addAll(zonas);
  }

  void _reacomodarZonas(Vector2 canvasSize) {
    final ancho = canvasSize.x;
    final alto = canvasSize.y;

    for (final zona in zonas) {
      if (zona is Campo) {
        if (zona.jugador) {
          zona.position = Vector2(ancho * 0.145, alto * 0.489);
          zona.size = Vector2(ancho * 0.71, alto * 0.232);
        } else {
          zona.position = Vector2(ancho * 0.149, alto * 0.247);
          zona.size = Vector2(ancho * 0.71, alto * 0.232);
        }
      } else if (zona is Altar) {
        if (zona.jugador) {
          zona.position = Vector2(ancho * 0.145, alto * 0.725);
          zona.size = Vector2(ancho * 0.71, alto * 0.154);
        } else {
          zona.position = Vector2(ancho * 0.145, alto * 0.09);
          zona.size = Vector2(ancho * 0.71, alto * 0.154);
        }
      } else if (zona is Inframundo) {
        if (zona.jugador) {
          zona.position = Vector2(ancho * 0, alto * 0.678);
          zona.size = Vector2(ancho * 0.112, alto * 0.201);
        } else {
          zona.position = Vector2(ancho * 0, alto * 0.09);
          zona.size = Vector2(ancho * 0.112, alto * 0.201);
        }
      } else if (zona is Destierro) {
        if (zona.jugador) {
          zona.position = Vector2(ancho * 0.895, alto * 0.678);
          zona.size = Vector2(ancho * 0.110, alto * 0.099);
        } else {
          zona.position = Vector2(ancho * 0.895, alto * 0.089);
          zona.size = Vector2(ancho * 0.110, alto * 0.099);
        }
      } else if (zona is Aislamiento) {
        if (zona.jugador) {
          zona.position = Vector2(ancho * 0.895, alto * 0.778);
          zona.size = Vector2(ancho * 0.110, alto * 0.099);
        } else {
          zona.position = Vector2(ancho * 0.895, alto * 0.19);
          zona.size = Vector2(ancho * 0.110, alto * 0.099);
        }
      } else if (zona is Mazo) {
        if (zona.jugador) {
          zona.position = Vector2(ancho * 0.3, alto * 0.91);
          zona.size = Vector2(ancho * 0.405, alto * 0.09);
        } else {
          zona.position = Vector2(ancho * 0.325, alto * 0.0);
          zona.size = Vector2(ancho * 0.405, alto * 0.054);
        }
      } else if (zona is Vida) {
        if (zona.jugador) {
          zona.position = Vector2(ancho * 0.75, alto * 0.92);
          zona.size = Vector2(ancho * 0.18, alto * 0.04);
        } else {
          zona.position = Vector2(ancho * 0.78, alto * 0.015);
          zona.size = Vector2(ancho * 0.18, alto * 0.04);
        }
      } else if (zona is Avatar) {
        if (zona.jugador) {
          zona.position = Vector2(ancho * 0, alto * 0.424);
          zona.size = Vector2(ancho * 0.112, alto * 0.1);
        } else {
          zona.position = Vector2(ancho * 0.89, alto * 0.424);
          zona.size = Vector2(ancho * 0.112, alto * 0.1);
        }
      } else if (zona is Tonal) {
        if (zona.jugador) {
          zona.position = Vector2(ancho * 0.12, alto * 0.92);
          zona.size = Vector2(ancho * 0.15, alto * 0.04);
        } else {
          zona.position = Vector2(ancho * 0.14, alto * 0.015);
          zona.size = Vector2(ancho * 0.15, alto * 0.04);
        }
      }
    }
  }

  @override
  // Funcion para manejar el redimensionamiento de la pantalla
  // ignore: avoid_renaming_method_parameters
  void onGameResize(Vector2 canvasSize) {
    super.onGameResize(canvasSize);
    // Solo reajustar si el fondo ya existe
    if (fondo != null) {
      fondo!.size = canvasSize;
    }
    // Reacomodar las zonas según el nuevo tamaño
    _reacomodarZonas(canvasSize);
  }
}