// lib/screens/servicios_screen.dart
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/servicio.dart';

class ServiciosScreen extends StatefulWidget {
  @override
  _ServiciosScreenState createState() => _ServiciosScreenState();
}

class _ServiciosScreenState extends State<ServiciosScreen> {
  late Future<List<Servicio>> _future;

  Future<List<Servicio>> fetch() async {
    final data = await ApiService.fetchServicios();
    return (data as List).map((e) => Servicio.fromJson(e)).toList();
  }

  @override
  void initState() {
    super.initState();
    _future = fetch();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Servicios')),
      body: FutureBuilder<List<Servicio>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting)
            return Center(child: CircularProgressIndicator());
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          final list = snap.data ?? [];
          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, i) {
              final s = list[i];
              return Card(
                margin: EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                child: ListTile(
                  title: Text(s.nombre),
                  subtitle: Text(s.descripcion),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
