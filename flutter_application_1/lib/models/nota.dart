class Nota {
  int? id;
  String titulo;
  String contenido;
  String fecha;

  Nota({this.id, required this.titulo, required this.contenido, required this.fecha});

  // Convertir Nota a Map
  Map<String, dynamic> toMap() {
    var map = <String, dynamic>{
      'titulo': titulo,
      'contenido': contenido,
      'fecha': fecha,
    };
    if (id != null) {
      map['id'] = id;
    }
    return map;
  }

  // Convertir Map a Nota
  factory Nota.fromMap(Map<String, dynamic> map) {
    return Nota(
      id: map['id'],
      titulo: map['titulo'],
      contenido: map['contenido'],
      fecha: map['fecha'],
    );
  }
}
