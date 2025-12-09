// lib/screens/area_detalle_screen.dart
import 'package:flutter/material.dart';
import '../models/area.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_map/flutter_map.dart';

class AreaDetalleScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Area area = ModalRoute.of(context)!.settings.arguments as Area;
    return Scaffold(
      appBar: AppBar(title: Text(area.nombre)),
      body: ListView(
        children: [
          if (area.imagen.isNotEmpty)
            Image.network(area.imagen, height: 220, fit: BoxFit.cover),
          Padding(padding: EdgeInsets.all(12), child: Text(area.descripcion)),
          SizedBox(height: 12),
          Container(
            height: 300,
            child: FlutterMap(
              options: MapOptions(
                center: LatLng(area.lat, area.lng),
                zoom: 10.0,
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                  subdomains: ['a', 'b', 'c'],
                ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: LatLng(area.lat, area.lng),
                      width: 80,
                      height: 80,
                      builder: (ctx) => Icon(Icons.location_on, size: 48),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
