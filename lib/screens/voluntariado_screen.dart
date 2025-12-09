// lib/screens/voluntariado_screen.dart
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../utils/validators.dart';

class VoluntariadoScreen extends StatefulWidget {
  @override
  _VoluntariadoScreenState createState() => _VoluntariadoScreenState();
}

class _VoluntariadoScreenState extends State<VoluntariadoScreen> {
  final _formKey = GlobalKey<FormState>();
  final cedulaCtrl = TextEditingController();
  final nombreCtrl = TextEditingController();
  final correoCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final telefonoCtrl = TextEditingController();

  bool loading = false;

  void enviar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => loading = true);
    final body = {
      'cedula': cedulaCtrl.text,
      'nombre': nombreCtrl.text,
      'email': correoCtrl.text,
      'password': passCtrl.text,
      'telefono': telefonoCtrl.text,
    };

    try {
      final resp = await ApiService.enviarVoluntario(body);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Solicitud enviada')));
      _formKey.currentState!.reset();
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  void dispose() {
    cedulaCtrl.dispose();
    nombreCtrl.dispose();
    correoCtrl.dispose();
    passCtrl.dispose();
    telefonoCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Voluntariado')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: cedulaCtrl,
                decoration: InputDecoration(labelText: 'Cédula'),
                validator: Validators.required,
              ),
              TextFormField(
                controller: nombreCtrl,
                decoration: InputDecoration(labelText: 'Nombre y Apellido'),
                validator: Validators.required,
              ),
              TextFormField(
                controller: correoCtrl,
                decoration: InputDecoration(labelText: 'Correo'),
                keyboardType: TextInputType.emailAddress,
                validator: Validators.email,
              ),
              TextFormField(
                controller: passCtrl,
                decoration: InputDecoration(labelText: 'Contraseña'),
                obscureText: true,
                validator: (v) => Validators.minLength(v, 6),
              ),
              TextFormField(
                controller: telefonoCtrl,
                decoration: InputDecoration(labelText: 'Teléfono'),
                validator: Validators.required,
                keyboardType: TextInputType.phone,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: loading ? null : enviar,
                child: loading
                    ? CircularProgressIndicator(color: Colors.white)
                    : Text('Enviar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
