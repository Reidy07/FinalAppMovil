// lib/widgets/noticia_card.dart
import 'package:flutter/material.dart';
import '../models/noticia.dart';

class NoticiaCard extends StatelessWidget {
  final Noticia noticia;
  final VoidCallback? onTap;

  NoticiaCard({required this.noticia, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      child: ListTile(
        leading: noticia.imagen.isNotEmpty
            ? Image.network(noticia.imagen, width: 80, fit: BoxFit.cover)
            : null,
        title: Text(noticia.titulo),
        subtitle: Text(noticia.fecha),
        onTap: onTap,
      ),
    );
  }
}
