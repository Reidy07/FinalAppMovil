// lib/screens/mapa_areas_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../services/api_service.dart';
import '../models/area.dart';

class MapaAreasScreen extends StatefulWidget {
  @override
  _MapaAreasScreenState createState() => _MapaAreasScreenState();
}

class _MapaAreasScreenState extends State<MapaAreasScreen> {
  late Future<List<Area>> _future;

  Future<List<Area>> fetch() async {
    final data = await ApiService.fetchAreasProtegidas();
    return (data as List).map((e) => Area.fromJson(e)).toList();
  }

  @override
  void initState() {
    super.initState();
    _future = fetch();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mapa de Áreas Protegidas')),
      body: FutureBuilder<List<Area>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting)
            return Center(child: CircularProgressIndicator());
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          final areas = snap.data ?? [];
          final markers = areas
              .map(
                (a) => Marker(
                  point: LatLng(a.lat, a.lng),
                  width: 60,
                  height: 60,
                  builder: (ctx) => GestureDetector(
                    onTap: () => Navigator.pushNamed(
                      context,
                      '/area_detalle',
                      arguments: a,
                    ),
                    child: Icon(Icons.location_on, size: 36),
                  ),
                ),
              )
              .toList();

          final center = areas.isNotEmpty
              ? LatLng(areas[0].lat, areas[0].lng)
              : LatLng(18.5, -69.9);
          return FlutterMap(
            options: MapOptions(center: center, zoom: 7.0),
            children: [
              TileLayer(
                urlTemplate:
                    'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                subdomains: ['a', 'b', 'c'],
              ),
              MarkerLayer(markers: markers),
            ],
          );
        },
      ),
    );
  }
}
