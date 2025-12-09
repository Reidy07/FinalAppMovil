// lib/models/servicio.dart
class Servicio {
  final int id;
  final String nombre;
  final String descripcion;

  Servicio({required this.id, required this.nombre, required this.descripcion});

  factory Servicio.fromJson(Map<String, dynamic> json) {
    return Servicio(
      id: json['id'] ?? 0,
      nombre: json['nombre'] ?? json['title'] ?? '',
      descripcion: json['descripcion'] ?? json['description'] ?? '',
    );
  }
}
