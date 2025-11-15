import 'package:flame/components.dart';
import 'package:neoaztlan/Componentes/carta.dart';

class ZonaBatalla extends PositionComponent {
  @override
  bool get debugMode => true;

  final List<Carta> cartas = [];
  
  @override
  Future<void> onLoad() async {
    await super.onLoad();
    // Inicializamos con cartas vacías o podrías agregar cartas aquí si lo deseas
  }

  void agregarCarta(Carta carta) {
    cartas.add(carta);
    add(carta);
    reacomodar();
  }

  void removerCarta(Carta carta) {
    cartas.remove(carta);
    remove(carta);
    reacomodar();
  }

  void reacomodar() {
    if (cartas.isEmpty) return;

    double espacio = 0;
    double cartaWidth = 0;
    double cartaHeight = 0;
    final isPortrait = size.y > size.x;

    if (isPortrait) { 
      // Horizontal
      cartaWidth = size.x / 3;   
      cartaHeight = size.y / 5; 
      espacio = (size.y - (4 * cartaHeight)) / 5;
      
      // Reorganizar todas las cartas
      for (int i = 0; i < cartas.length; i++) {
        final carta = cartas[i];
        if (i < 4) {
          // Jugador (primeras 4 cartas)
          final y = espacio * (i + 1) + cartaHeight * i;
          final x = size.x / 2 + (size.x - cartaWidth) / 8;
          carta.position = Vector2(x, y);
        } else if (i < 8) {
          // Oponente (siguientes 4 cartas)
          final iOponente = i - 4;
          final y = espacio * (iOponente + 1) + cartaHeight * iOponente;
          final x = (size.x - cartaWidth) / 8;
          carta.position = Vector2(x, y);
        }
        carta.size = Vector2(cartaWidth, cartaHeight);
      }
    } else {
      // Vertical
      cartaWidth = size.x / 5; 
      cartaHeight = size.y / 3;
      espacio = (size.x - (4 * cartaWidth)) / 5;
      
      // Reorganizar todas las cartas
      for (int i = 0; i < cartas.length; i++) {
        final carta = cartas[i];
        if (i < 4) {
          // Jugador (primeras 4 cartas)
          final x = espacio * (i + 1) + cartaWidth * i;
          final y = size.y / 2 + (size.y - cartaHeight) / 8;
          carta.position = Vector2(x, y);
        } else if (i < 8) {
          // Oponente (siguientes 4 cartas)
          final iOponente = i - 4;
          final x = espacio * (iOponente + 1) + cartaWidth * iOponente;
          final y = (size.y - cartaHeight) / 8;
          carta.position = Vector2(x, y);
        }
        carta.size = Vector2(cartaWidth, cartaHeight);
      }
    }
  }
}