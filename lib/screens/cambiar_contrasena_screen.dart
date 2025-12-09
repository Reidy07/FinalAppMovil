// lib/screens/cambiar_contrasena_screen.dart
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../utils/validators.dart';

class CambiarContrasenaScreen extends StatefulWidget {
  @override
  _CambiarContrasenaScreenState createState() =>
      _CambiarContrasenaScreenState();
}

class _CambiarContrasenaScreenState extends State<CambiarContrasenaScreen> {
  final _formKey = GlobalKey<FormState>();
  final oldCtrl = TextEditingController();
  final newCtrl = TextEditingController();
  bool loading = false;

  void cambiar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => loading = true);
    try {
      final body = {'old_password': oldCtrl.text, 'new_password': newCtrl.text};
      await ApiService.cambiarContrasena(body);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Contraseña actualizada')));
      Navigator.pop(context);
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
    oldCtrl.dispose();
    newCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cambiar Contraseña')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: oldCtrl,
                decoration: InputDecoration(labelText: 'Contraseña actual'),
                obscureText: true,
                validator: Validators.required,
              ),
              TextFormField(
                controller: newCtrl,
                decoration: InputDecoration(labelText: 'Nueva contraseña'),
                obscureText: true,
                validator: (v) => Validators.minLength(v, 6),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: loading ? null : cambiar,
                child: loading
                    ? CircularProgressIndicator(color: Colors.white)
                    : Text('Cambiar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
