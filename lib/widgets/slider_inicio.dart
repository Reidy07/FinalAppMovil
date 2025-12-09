// lib/widgets/slider_inicio.dart
import 'package:flutter/material.dart';

class SliderInicio extends StatelessWidget {
  final List<Map<String, String>> slides = [
    {
      'image': 'assets/slider1.jpg',
      'title': 'Cuida los bosques',
      'subtitle': 'Protege la biodiversidad',
    },
    {
      'image': 'assets/slider2.jpg',
      'title': 'Recicla hoy',
      'subtitle': 'Reduce, Reutiliza, Recicla',
    },
    {
      'image': 'assets/slider3.jpg',
      'title': 'Ahorra agua',
      'subtitle': 'Cada gota cuenta',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: PageView.builder(
        itemCount: slides.length,
        itemBuilder: (context, i) {
          final s = slides[i];
          return Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(s['image']!, fit: BoxFit.cover),
              Container(color: Colors.black.withOpacity(0.3)),
              Positioned(
                left: 16,
                bottom: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s['title']!,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      s['subtitle']!,
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
