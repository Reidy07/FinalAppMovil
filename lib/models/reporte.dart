// lib/models/reporte.dart
class Reporte {
  final String codigo;
  final String fecha;
  final String titulo;
  final String descripcion;
  final String foto;
  final String estado;
  final String comentario;
  final double lat;
  final double lng;

  Reporte({
    required this.codigo,
    required this.fecha,
    required this.titulo,
    required this.descripcion,
    required this.foto,
    required this.estado,
    required this.comentario,
    required this.lat,
    required this.lng,
  });

  factory Reporte.fromJson(Map<String, dynamic> json) {
    double parseDouble(dynamic v) {
      if (v == null) return 0.0;
      if (v is double) return v;
      if (v is int) return v.toDouble();
      return double.tryParse(v.toString()) ?? 0.0;
    }

    return Reporte(
      codigo: json['codigo'] ?? json['id']?.toString() ?? '',
      fecha: json['fecha'] ?? '',
      titulo: json['titulo'] ?? json['title'] ?? '',
      descripcion: json['descripcion'] ?? json['description'] ?? '',
      foto: json['foto'] ?? json['image'] ?? '',
      estado: json['estado'] ?? json['status'] ?? '',
      comentario: json['comentario'] ?? json['comment'] ?? '',
      lat: parseDouble(json['latitud'] ?? json['lat']),
      lng: parseDouble(json['longitud'] ?? json['lng']),
    );
  }
}
