// lib/screens/areas_screen.dart
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/area.dart';

class AreasScreen extends StatefulWidget {
  @override
  _AreasScreenState createState() => _AreasScreenState();
}

class _AreasScreenState extends State<AreasScreen> {
  late Future<List<Area>> _future;
  List<Area> _areas = [];
  List<Area> _filtered = [];

  Future<List<Area>> fetch() async {
    final data = await ApiService.fetchAreasProtegidas();
    return (data as List).map((e) => Area.fromJson(e)).toList();
  }

  @override
  void initState() {
    super.initState();
    _future = fetch();
    _future.then((value) {
      _areas = value;
      _filtered = _areas;
    });
  }

  void _search(String q) {
    setState(() {
      _filtered = _areas
          .where((a) => a.nombre.toLowerCase().contains(q.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Áreas Protegidas')),
      body: FutureBuilder<List<Area>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting)
            return Center(child: CircularProgressIndicator());
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          final areas = snap.data ?? [];
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Buscar área',
                  ),
                  onChanged: _search,
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: _filtered.length,
                  itemBuilder: (context, i) {
                    final a = _filtered[i];
                    return Card(
                      margin: EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                      child: ListTile(
                        leading: a.imagen.isNotEmpty
                            ? Image.network(
                                a.imagen,
                                width: 80,
                                fit: BoxFit.cover,
                              )
                            : null,
                        title: Text(a.nombre),
                        subtitle: Text(
                          a.descripcion.length > 60
                              ? '${a.descripcion.substring(0, 60)}...'
                              : a.descripcion,
                        ),
                        onTap: () => Navigator.pushNamed(
                          context,
                          '/area_detalle',
                          arguments: a,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
