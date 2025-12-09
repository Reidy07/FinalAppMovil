// lib/screens/reportar_screen.dart
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:convert';
import '../services/api_service.dart';
import '../utils/validators.dart';
import 'package:geolocator/geolocator.dart';

class ReportarScreen extends StatefulWidget {
  @override
  _ReportarScreenState createState() => _ReportarScreenState();
}

class _ReportarScreenState extends State<ReportarScreen> {
  final _formKey = GlobalKey<FormState>();
  final tituloCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  String? base64Foto;
  double? lat;
  double? lng;
  bool loading = false;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final foto =
        await picker.pickImage(source: ImageSource.camera, imageQuality: 70);
    if (foto != null) {
      final bytes = await foto.readAsBytes();
      setState(() {
        base64Foto = base64Encode(bytes);
      });
    }
  }

  Future<void> _getLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Active el GPS')));
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied)
      permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Permiso de ubicación denegado')));
      return;
    }

    final pos = await Geolocator.getCurrentPosition();
    setState(() {
      lat = pos.latitude;
      lng = pos.longitude;
    });
  }

  void enviar() async {
    if (!_formKey.currentState!.validate()) return;
    if (base64Foto == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Agrega una foto')));
      return;
    }
    if (lat == null || lng == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Obtén la ubicación')));
      return;
    }
    setState(() => loading = true);
    final body = {
      'titulo': tituloCtrl.text,
      'descripcion': descCtrl.text,
      'foto': base64Foto,
      'latitud': lat,
      'longitud': lng,
    };
    try {
      await ApiService.reportarDano(body);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Reporte enviado')));
      _formKey.currentState!.reset();
      setState(() {
        base64Foto = null;
        lat = null;
        lng = null;
      });
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  void dispose() {
    tituloCtrl.dispose();
    descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reportar Daño Ambiental')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                      controller: tituloCtrl,
                      decoration: InputDecoration(labelText: 'Título'),
                      validator: Validators.required),
                  TextFormField(
                      controller: descCtrl,
                      decoration: InputDecoration(labelText: 'Descripción'),
                      validator: Validators.required,
                      maxLines: 4),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      ElevatedButton.icon(
                          onPressed: _pickImage,
                          icon: Icon(Icons.camera_alt),
                          label: Text('Tomar foto')),
                      SizedBox(width: 10),
                      ElevatedButton.icon(
                          onPressed: _getLocation,
                          icon: Icon(Icons.my_location),
                          label: Text('Obtener ubicación')),
                    ],
                  ),
                  if (base64Foto != null)
                    Padding(
                        padding: EdgeInsets.only(top: 8),
                        child: Text('Foto lista')),
                  if (lat != null && lng != null)
                    Padding(
                        padding: EdgeInsets.only(top: 8),
                        child: Text('Ubicación: $lat, $lng')),
                  SizedBox(height: 20),
                  ElevatedButton(
                      onPressed: loading ? null : enviar,
                      child: loading
                          ? CircularProgressIndicator(color: Colors.white)
                          : Text('Enviar reporte')),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
