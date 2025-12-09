// lib/screens/sobre_screen.dart
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SobreScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final videoUrl =
        'https://www.youtube.com/watch?v=dummy'; // reemplazar con video real

    return Scaffold(
      appBar: AppBar(title: Text('Sobre Nosotros')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(
          children: [
            Text(
              'Historia',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'El Ministerio de Medio Ambiente y Recursos Naturales es la institución del Estado dominicano encargada de proteger, regular y administrar los recursos naturales del país.Su creación marcó un paso importante en la modernización ambiental de la República Dominicana.',
            ),
            SizedBox(height: 12),
            Text(
              'Misión',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text(
                'Proteger, conservar y manejar de forma sostenible los recursos naturales y el medio ambiente de la República Dominicana, regulando las actividades humanas y promoviendo el desarrollo sostenible para garantizar una mejor calidad de vida para la población y para las futuras generaciones.'),
            SizedBox(height: 12),
            Text(
              'Vision',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text(
                'Ser una institución líder, moderna y eficiente en la gestión ambiental, reconocida por garantizar la protección, conservación y uso sostenible de los recursos naturales, asegurando un equilibrio entre el desarrollo económico y la preservación del medio ambiente'),
            SizedBox(height: 12),
            Text(
              'Video institucional',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: () async {
                if (await canLaunchUrl(Uri.parse(videoUrl))) {
                  await launchUrl(Uri.parse(videoUrl));
                }
              },
              icon: Icon(Icons.play_circle),
              label: Text('Ver video'),
            ),
          ],
        ),
      ),
    );
  }
}
