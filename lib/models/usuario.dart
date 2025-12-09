// lib/models/usuario.dart
class Usuario {
  final int id;
  final String nombre;
  final String email;
  final String token;

  Usuario({
    required this.id,
    required this.nombre,
    required this.email,
    required this.token,
  });

  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      id: json['id'] ?? 0,
      nombre: json['nombre'] ?? json['name'] ?? '',
      email: json['email'] ?? '',
      token: json['token'] ?? json['access_token'] ?? '',
    );
  }
}
