// lib/screens/noticias_screen.dart
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/noticia.dart';
import '../widgets/noticia_card.dart';

class NoticiasScreen extends StatefulWidget {
  @override
  _NoticiasScreenState createState() => _NoticiasScreenState();
}

class _NoticiasScreenState extends State<NoticiasScreen> {
  late Future<List<Noticia>> _future;

  Future<List<Noticia>> fetch() async {
    final data = await ApiService.fetchNoticias();
    return (data as List).map((e) => Noticia.fromJson(e)).toList();
  }

  @override
  void initState() {
    super.initState();
    _future = fetch();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Noticias Ambientales')),
      body: FutureBuilder<List<Noticia>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting)
            return Center(child: CircularProgressIndicator());
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          final noticias = snap.data ?? [];
          if (noticias.isEmpty) return Center(child: Text('No hay noticias'));
          return ListView.builder(
            itemCount: noticias.length,
            itemBuilder: (context, i) {
              final n = noticias[i];
              return NoticiaCard(
                noticia: n,
                onTap: () {
                  // Detalle simple: mostrar diálogo
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: Text(n.titulo),
                      content: SingleChildScrollView(
                        child: Column(
                          children: [
                            if (n.imagen.isNotEmpty) Image.network(n.imagen),
                            SizedBox(height: 8),
                            Text(n.descripcion),
                            SizedBox(height: 8),
                            Text('Fecha: ${n.fecha}'),
                          ],
                        ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text('Cerrar'),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
