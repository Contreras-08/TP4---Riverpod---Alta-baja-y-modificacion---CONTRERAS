import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/destino.dart';

const _uuid = Uuid();

final _datosIniciales = <Destino>[
  Destino(
    id: _uuid.v4(),
    nombre: 'Machu Picchu',
    descripcion:
        'Antigua ciudadela inca ubicada en lo alto de los Andes peruanos. '
        'Es una de las maravillas del mundo moderno y un sitio arqueológico impresionante '
        'rodeado de montañas y nubes.',
    imagen: 'https://images.unsplash.com/photo-1526392060635-9d6019884377?w=600&fit=crop',
    pais: 'Perú',
    continente: 'Sudamérica',
    clima: 'Templado',
    costoEstimado: 1200,
  ),
  Destino(
    id: _uuid.v4(),
    nombre: 'Santorini',
    descripcion:
        'Isla griega famosa por sus casas blancas con cúpulas azules, '
        'atardeceres increíbles sobre el mar Egeo y playas volcánicas. '
        'Un destino romántico por excelencia.',
    imagen: 'https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?w=600&fit=crop',
    pais: 'Grecia',
    continente: 'Europa',
    clima: 'Mediterráneo',
    costoEstimado: 1800,
  ),
  Destino(
    id: _uuid.v4(),
    nombre: 'Tokio',
    descripcion:
        'Capital de Japón que combina la tradición con la modernidad. '
        'Templos históricos conviven con rascacielos futuristas, '
        'tecnología de punta y una gastronomía incomparable.',
    imagen: 'https://images.unsplash.com/photo-1540959733332-eab4deabeeaf?w=600&fit=crop',
    pais: 'Japón',
    continente: 'Asia',
    clima: 'Templado húmedo',
    costoEstimado: 2500,
  ),
  Destino(
    id: _uuid.v4(),
    nombre: 'Marrakech',
    descripcion:
        'Ciudad imperial de Marruecos con mercados vibrantes, palacios '
        'históricos y jardines exóticos. Su medina es Patrimonio de la Humanidad '
        'y ofrece una experiencia cultural única.',
    imagen: 'https://images.unsplash.com/photo-1489749798305-4fea3ae63d43?w=600&fit=crop',
    pais: 'Marruecos',
    continente: 'África',
    clima: 'Árido cálido',
    costoEstimado: 900,
  ),
  Destino(
    id: _uuid.v4(),
    nombre: 'Bariloche',
    descripcion:
        'Ciudad patagónica rodeada de lagos cristalinos, bosques y montañas nevadas. '
        'Ideal para esquiar en invierno y hacer trekking en verano. '
        'Famosa también por sus chocolates artesanales.',
    imagen: 'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=600&fit=crop',
    pais: 'Argentina',
    continente: 'Sudamérica',
    clima: 'Frío',
    costoEstimado: 800,
  ),
];

class DestinosNotifier extends StateNotifier<List<Destino>> {
  DestinosNotifier() : super([..._datosIniciales]);

  void agregar(Destino destino) {
    state = [...state, destino];
  }

  void modificar(Destino actualizado) {
    state = [
      for (final d in state)
        if (d.id == actualizado.id) actualizado else d,
    ];
  }

  void eliminar(String id) {
    state = state.where((d) => d.id != id).toList();
  }
}

final destinosProvider =
    StateNotifierProvider<DestinosNotifier, List<Destino>>((ref) {
  return DestinosNotifier();
});
