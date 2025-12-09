// lib/app_routes.dart
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/sobre_screen.dart';
import 'screens/servicios_screen.dart';
import 'screens/noticias_screen.dart';
import 'screens/videos_screen.dart';
import 'screens/areas_screen.dart';
import 'screens/mapa_areas_screen.dart';
import 'screens/voluntariado_screen.dart';
import 'screens/login_screen.dart';
import 'screens/reportar_screen.dart';
import 'screens/mis_reportes_screen.dart';
import 'screens/cambiar_contrasena_screen.dart';
import 'screens/area_detalle_screen.dart';

class AppRoutes {
  static final Map<String, WidgetBuilder> routes = {
    '/sobre': (_) => SobreScreen(),
    '/servicios': (_) => ServiciosScreen(),
    '/noticias': (_) => NoticiasScreen(),
    '/videos': (_) => VideosScreen(),
    '/areas': (_) => AreasScreen(),
    '/area_detalle': (_) => AreaDetalleScreen(),
    '/mapa_areas': (_) => MapaAreasScreen(),
    '/voluntariado': (_) => VoluntariadoScreen(),
    '/login': (_) => LoginScreen(),
    '/reportar': (_) => ReportarScreen(),
    '/mis_reportes': (_) => MisReportesScreen(),
    '/cambiar_contrasena': (_) => CambiarContrasenaScreen(),
  };
}
