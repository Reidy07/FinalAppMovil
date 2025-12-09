// lib/models/area.dart
class Area {
  final int id;
  final String nombre;
  final String descripcion;
  final double lat;
  final double lng;
  final String imagen;

  Area({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.lat,
    required this.lng,
    required this.imagen,
  });

  factory Area.fromJson(Map<String, dynamic> json) {
    double parseDouble(dynamic v) {
      if (v == null) return 0.0;
      if (v is double) return v;
      if (v is int) return v.toDouble();
      return double.tryParse(v.toString()) ?? 0.0;
    }

    return Area(
      id: json['id'] ?? 0,
      nombre: json['nombre'] ?? json['name'] ?? '',
      descripcion: json['descripcion'] ?? json['description'] ?? '',
      lat: parseDouble(json['latitud'] ?? json['lat'] ?? 0.0),
      lng: parseDouble(json['longitud'] ?? json['lng'] ?? json['lon'] ?? 0.0),
      imagen: json['imagen'] ?? json['image'] ?? '',
    );
  }
}
