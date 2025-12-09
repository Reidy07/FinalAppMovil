// lib/services/api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

/// Servicio central para llamadas a la API.
/// Ajusta los endpoints según la documentación real.
class ApiService {
  static const String baseUrl = 'https://adamix.net/medioambiente/';

  static Future<dynamic> get(String endpoint) async {
    final url = Uri.parse('$baseUrl$endpoint');
    final resp = await http.get(url);
    if (resp.statusCode == 200) {
      return json.decode(resp.body);
    } else {
      throw Exception('Error ${resp.statusCode}: ${resp.body}');
    }
  }

  static Future<dynamic> post(
      String endpoint, Map<String, dynamic> body) async {
    final url = Uri.parse('$baseUrl$endpoint');
    final resp = await http.post(url,
        headers: {'Content-Type': 'application/json'}, body: json.encode(body));
    if (resp.statusCode == 200 || resp.statusCode == 201) {
      return json.decode(resp.body);
    } else {
      throw Exception('Error ${resp.statusCode}: ${resp.body}');
    }
  }

  // Funciones concretas (ajusta nombres de endpoint según doc)
  static Future<List<dynamic>> fetchServicios() async {
    return await get('servicios'); // cambiar si necesario
  }

  static Future<List<dynamic>> fetchNoticias() async {
    return await get('noticias'); // cambiar si necesario
  }

  static Future<List<dynamic>> fetchAreasProtegidas() async {
    return await get('areas_protegidas.php');
  }

  static Future<List<dynamic>> fetchVideos() async {
    return await get('videos'); // cambiar si necesario
  }

  static Future<dynamic> enviarVoluntario(Map<String, dynamic> data) async {
    return await post('voluntariado', data); // cambiar
  }

  static Future<dynamic> reportarDano(Map<String, dynamic> data) async {
    return await post('reportes', data); // cambiar
  }

  static Future<dynamic> login(String email, String password) async {
    return await post(
        'login', {'email': email, 'password': password}); // cambiar
  }

  static Future<dynamic> cambiarContrasena(Map<String, dynamic> data) async {
    return await post('cambiar_contrasena', data); // cambiar
  }

  // Agrega más funciones según la API...
}
