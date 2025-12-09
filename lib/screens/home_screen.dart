// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import '../widgets/slider_inicio.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:provider/provider.dart';
import '../main.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final session = Provider.of<SessionProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text('Ministerio de Medio Ambiente')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.green),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset('assets/logo_ministerio.png', height: 60),
                  SizedBox(height: 8),
                  Text(
                    'Ministerio de Medio Ambiente',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ],
              ),
            ),
            ListTile(
              title: Text('Inicio'),
              leading: Icon(Icons.home),
              onTap: () => Navigator.pushReplacementNamed(context, '/'),
            ),
            ListTile(
              title: Text('Sobre Nosotros'),
              leading: Icon(Icons.info),
              onTap: () => Navigator.pushNamed(context, '/sobre'),
            ),
            ListTile(
              title: Text('Servicios'),
              leading: Icon(Icons.room_service),
              onTap: () => Navigator.pushNamed(context, '/servicios'),
            ),
            ListTile(
              title: Text('Noticias'),
              leading: Icon(Icons.newspaper),
              onTap: () => Navigator.pushNamed(context, '/noticias'),
            ),
            ListTile(
              title: Text('Videos Educativos'),
              leading: Icon(Icons.video_library),
              onTap: () => Navigator.pushNamed(context, '/videos'),
            ),
            ListTile(
              title: Text('Áreas Protegidas'),
              leading: Icon(Icons.park),
              onTap: () => Navigator.pushNamed(context, '/areas'),
            ),
            ListTile(
              title: Text('Mapa de Áreas'),
              leading: Icon(Icons.map),
              onTap: () => Navigator.pushNamed(context, '/mapa_areas'),
            ),
            ListTile(
              title: Text('Voluntariado'),
              leading: Icon(Icons.volunteer_activism),
              onTap: () => Navigator.pushNamed(context, '/voluntariado'),
            ),
            Divider(),
            session.isLoggedIn
                ? Column(
                    children: [
                      ListTile(
                        title: Text('Reportar Daño'),
                        leading: Icon(Icons.report),
                        onTap: () => Navigator.pushNamed(context, '/reportar'),
                      ),
                      ListTile(
                        title: Text('Mis Reportes'),
                        leading: Icon(Icons.list),
                        onTap: () =>
                            Navigator.pushNamed(context, '/mis_reportes'),
                      ),
                      ListTile(
                        title: Text('Cambiar Contraseña'),
                        leading: Icon(Icons.lock),
                        onTap: () =>
                            Navigator.pushNamed(context, '/cambiar_contrasena'),
                      ),
                      ListTile(
                        title: Text('Cerrar Sesión'),
                        leading: Icon(Icons.exit_to_app),
                        onTap: () {
                          session.clear();
                          Navigator.pushReplacementNamed(context, '/');
                        },
                      ),
                    ],
                  )
                : ListTile(
                    title: Text('Iniciar Sesión'),
                    leading: Icon(Icons.login),
                    onTap: () => Navigator.pushNamed(context, '/login'),
                  ),
            Divider(),
            ListTile(
              title: Text('Equipo de Desarrollo'),
              leading: Icon(Icons.people),
              onTap: () async {
                final url = 'https://t.me/tu_usuario_telegram'; // cambiar
                if (await canLaunchUrl(Uri.parse(url))) {
                  await launchUrl(Uri.parse(url));
                }
              },
            ),
          ],
        ),
      ),
      body: ListView(
        children: [
          SliderInicio(),
          Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              'Últimas noticias',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          // mini-sección de noticias: redirige a pantalla completa
          Card(
            margin: EdgeInsets.symmetric(horizontal: 12),
            child: ListTile(
              leading: Icon(Icons.newspaper),
              title: Text('Ver noticias ambientales'),
              trailing: Icon(Icons.arrow_forward),
              onTap: () => Navigator.pushNamed(context, '/noticias'),
            ),
          ),
          SizedBox(height: 12),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              'Participa',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Card(
            margin: EdgeInsets.symmetric(horizontal: 12),
            child: ListTile(
              leading: Icon(Icons.volunteer_activism),
              title: Text('Conviértete en voluntario'),
              subtitle: Text('Ayuda en proyectos de conservación'),
              onTap: () => Navigator.pushNamed(context, '/voluntariado'),
            ),
          ),
          SizedBox(height: 30),
          Center(child: Text('© Ministerio de Medio Ambiente - RD')),
          SizedBox(height: 30),
          SizedBox(height: 30),
          Center(child: Text('APP de Reidy Adrian Diaz Mendez, 2023-1723')),
          SizedBox(height: 30),
        ],
      ),
    );
  }
}
