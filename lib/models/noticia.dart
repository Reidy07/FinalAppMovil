// lib/models/noticia.dart
class Noticia {
  final int id;
  final String titulo;
  final String descripcion;
  final String fecha;
  final String imagen;

  Noticia({
    required this.id,
    required this.titulo,
    required this.descripcion,
    required this.fecha,
    required this.imagen,
  });

  factory Noticia.fromJson(Map<String, dynamic> json) {
    return Noticia(
      id: int.tryParse(json['id'].toString()) ?? 0,
      titulo: json['titulo'] ?? json['title'] ?? '',
      descripcion: json['descripcion'] ?? json['body'] ?? '',
      fecha: json['fecha'] ?? json['date'] ?? '',
      imagen: json['imagen'] ?? json['image'] ?? '',
    );
  }
}
