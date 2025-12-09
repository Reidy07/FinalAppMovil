// lib/screens/mis_reportes_screen.dart
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/reporte.dart';

class MisReportesScreen extends StatefulWidget {
  @override
  _MisReportesScreenState createState() => _MisReportesScreenState();
}

class _MisReportesScreenState extends State<MisReportesScreen> {
  late Future<List<Reporte>> _future;

  Future<List<Reporte>> fetch() async {
    // Ajustar endpoint: supongamos 'mis_reportes'
    final data = await ApiService.get('mis_reportes');
    return (data as List).map((e) => Reporte.fromJson(e)).toList();
  }

  @override
  void initState() {
    super.initState();
    _future = fetch();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mis Reportes')),
      body: FutureBuilder<List<Reporte>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting)
            return Center(child: CircularProgressIndicator());
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          final list = snap.data ?? [];
          if (list.isEmpty)
            return Center(child: Text('No has realizado reportes'));
          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, i) {
              final r = list[i];
              return Card(
                margin: EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                child: ListTile(
                  title: Text(r.titulo),
                  subtitle: Text('Estado: ${r.estado}\nFecha: ${r.fecha}'),
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text(r.titulo),
                        content: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (r.foto.isNotEmpty) Image.network(r.foto),
                              SizedBox(height: 8),
                              Text(r.descripcion),
                              SizedBox(height: 8),
                              Text('Comentario: ${r.comentario}'),
                              Text('Código: ${r.codigo}'),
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
                ),
              );
            },
          );
        },
      ),
    );
  }
}
