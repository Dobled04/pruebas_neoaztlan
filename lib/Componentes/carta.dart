import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';

// Definimos un tamaño constante para todas las cartas.
final cartaSize = Vector2(60, 90);

class Carta extends PositionComponent with TapCallbacks, DragCallbacks {
  final String colorFrente;
  final String reversoPath;
  bool mostrandoFrente = true;
  // Indica si la carta está siendo arrastrada (true al iniciar drag, false al terminar).
  bool seEstaMoviendo = false;
  // Indica si la carta está en medio de la animación de volteo.
  bool isFlipping = false;
  late final Paint paint;

  // Sprites
  Sprite? reversoSprite;
  Sprite? frenteSprite;

  Carta({
    this.colorFrente = 'default_frente.png',
    this.reversoPath = 'default_reverso.png',
    Vector2? size,
    Vector2? position,
  }) : super(
          position: position ?? Vector2.zero(),
          size: size ?? cartaSize,
          anchor: Anchor.center,
        ) {
    paint = Paint()..color = Colors.grey;
  }

  // Helper para cargar sprite con logging
  Future<Sprite?> _tryLoadSprite(String path) async {
    try {
      final s = await Sprite.load(path);
      return s;
    } catch (e) {
      print('[Carta] NO se pudo cargar asset: $path -> $e');
      return null;
    }
  }

  @override
  Future<void> onLoad() async {
    scale = Vector2.all(1);

    if (reversoPath.isNotEmpty) {
      reversoSprite = await _tryLoadSprite('cartas/$reversoPath');
    }

    if (colorFrente.isNotEmpty) {
      frenteSprite = await _tryLoadSprite('cartas/$colorFrente');
    }

    await super.onLoad();
  }

  // Voltear con animación .
  void voltearAnimado() {
    if (isFlipping) return;
    isFlipping = true;

    // Usamos el efecto de scale en X para simular el volteo 3D.
    final shrink = ScaleEffect.to(
      Vector2(0, 1), // Escala a 0 en X
      EffectController(
        duration: 0.15,
        curve: Curves.easeIn,
      ),
      onComplete: () {
        // En el punto medio de la animación (scale.x = 0), cambiamos el estado
        mostrandoFrente = !mostrandoFrente;
      },
    );

    final expand = ScaleEffect.to(
      Vector2(1, 1), // Vuelve a escala 1 en X
      EffectController(
        duration: 0.15,
        curve: Curves.easeOut,
      ),
      onComplete: () {
        isFlipping = false;
      },
    );

    add(shrink);
    // Esperamos a que termine el encogimiento para iniciar la expansión
    Future.delayed(const Duration(milliseconds: 150), () {
      add(expand);
    });
  }

  @override
  void render(Canvas canvas) {
    // Dibujar según el estado.
    if (mostrandoFrente) {
      if (frenteSprite != null) {
        frenteSprite!.render(
          canvas,
          size: size,
        );
      } else {
        canvas.drawRect(size.toRect(), paint);
      }
    } else {
      if (reversoSprite != null) {
        reversoSprite!.render(
          canvas,
          size: size,
        );
      } else {
        canvas.drawRect(size.toRect(), paint);
      }
    }
  }

  // --- LÓGICA DE DRAG: ---

  // Cuando empieza a arrastrar (Tap sostenido)
  @override
  void onDragStart(DragStartEvent event) {
    // Si la interacción es un drag, seEstaMoviendo se pone a true
    seEstaMoviendo = true;

    // Traer al frente visualmente
    try {
      priority = (parent?.children.isEmpty ?? true)
          ? priority
          : (parent?.children.length ?? priority) + 1;
    } catch (_) {}

    super.onDragStart(event);
  }

  @override
  void onDragUpdate(DragUpdateEvent event) {
    position += event.localDelta;
    super.onDragUpdate(event);
  }

  @override
  void onDragEnd(DragEndEvent event) {
    // Al terminar de arrastrar, seEstaMoviendo vuelve a false
    seEstaMoviendo = false;
    onDragFinalizado(); // ✅ NUEVO: Llamar al método de detección de zona
    super.onDragEnd(event);
  }

  // ✅ NUEVO MÉTODO: Detectar en qué zona cayó la carta
  void onDragFinalizado() {
    // Buscar el tablero en el árbol del juego
    final tablero = findGame();
    
    // Si encontramos el tablero, recorremos sus hijos para buscar zonas
    if (tablero != null) {
      for (final component in tablero.children) {
        if (component is PositionComponent) {
          _verificarColisionConZona(component);
        }
      }
    }
  }

  // ✅ NUEVO MÉTODO: Verificar colisión con una zona específica
  void _verificarColisionConZona(PositionComponent zona) {
    final rectCarta = toRect();
    final rectZona = zona.toRect();

    // Verificar si la carta está dentro de la zona
    if (rectZona.contains(rectCarta.topLeft) || 
        rectZona.contains(rectCarta.center) ||
        rectZona.overlaps(rectCarta)) {
      
      // Intentar llamar al método agregarCarta si existe en la zona
      try {
        if (_tieneMetodoAgregarCarta(zona)) {
          // Usar dynamic para llamar al método sin verificación de tipos en tiempo de compilación
          (zona as dynamic).agregarCarta(this);
          print('Carta agregada a zona: ${zona.runtimeType}');
        }
      } catch (e) {
        print('Error al agregar carta a zona: $e');
      }
    }
  }

  // ✅ NUEVO MÉTODO: Verificar si la zona tiene el método agregarCarta
  bool _tieneMetodoAgregarCarta(PositionComponent zona) {
    try {
      // Intentar acceder al método usando dynamic
      final dynamic zonaDynamic = zona;
      final metodo = zonaDynamic.agregarCarta;
      return metodo is Function;
    } catch (e) {
      return false;
    }
  }

  // --- LÓGICA DE TAP: Solo Tap Seco ---

  // Usamos onTapUp para determinar si fue un tap limpio.
  @override
  void onTapUp(TapUpEvent event) {
    // Si NO se movió (fue un tap seco) Y NO está flipeando, haz el flip.
    if (!seEstaMoviendo && !isFlipping) {
      voltearAnimado();
    }

    // Importante: Reiniciamos seEstaMoviendo aquí también, aunque onDragEnd ya lo hizo,
    // por si fue un toque muy rápido que no registró un DragStart .
    seEstaMoviendo = false;

    super.onTapUp(event);
  }
}

// ------------------------------------
// ---- 4 tipos de cartas (Subclases) --
// ------------------------------------

class CartaGuerrero extends Carta {
  CartaGuerrero({super.position})
      : super(
          colorFrente: 'marco_guerrero.png',
          reversoPath: 'carta_guerrero.png',
        );
}

class CartaMito extends Carta {
  CartaMito({super.position})
      : super(
          colorFrente: 'marco_mito.png',
          reversoPath: 'carta_mito.png',
        );
}

class CartaLeyenda extends Carta {
  CartaLeyenda({super.position})
      : super(
          colorFrente: 'marco_leyenda.png',
          reversoPath: 'carta_leyenda.png',
        );
}

class CartaDios extends Carta {
  CartaDios({super.position})
      : super(
          colorFrente: 'marco_dios.png',
          reversoPath: 'carta_dios.png',
        );
}