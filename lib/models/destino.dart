class Destino {
  final String id;
  final String nombre;
  final String descripcion;
  final String imagen;
  final String pais;
  final String continente;
  final String clima;
  final double costoEstimado;

  Destino({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.imagen,
    required this.pais,
    required this.continente,
    required this.clima,
    required this.costoEstimado,
  });

  Destino copyWith({
    String? id,
    String? nombre,
    String? descripcion,
    String? imagen,
    String? pais,
    String? continente,
    String? clima,
    double? costoEstimado,
  }) {
    return Destino(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      descripcion: descripcion ?? this.descripcion,
      imagen: imagen ?? this.imagen,
      pais: pais ?? this.pais,
      continente: continente ?? this.continente,
      clima: clima ?? this.clima,
      costoEstimado: costoEstimado ?? this.costoEstimado,
    );
  }
}
