// lib/screens/login_screen.dart
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'package:provider/provider.dart';
import '../main.dart';
import '../utils/validators.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  bool loading = false;

  void login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => loading = true);
    try {
      final resp = await ApiService.login(emailCtrl.text, passCtrl.text);
      // espera que la API devuelva token y datos de usuario:
      final token =
          resp['token'] ?? resp['access_token'] ?? resp['data']?['token'];
      if (token != null) {
        final session = Provider.of<SessionProvider>(context, listen: false);
        await session.saveToken(token.toString());
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Sesión iniciada')));
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Login falló: respuesta sin token')),
        );
      }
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
    emailCtrl.dispose();
    passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Iniciar Sesión')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: emailCtrl,
                decoration: InputDecoration(labelText: 'Correo'),
                validator: Validators.email,
                keyboardType: TextInputType.emailAddress,
              ),
              TextFormField(
                controller: passCtrl,
                decoration: InputDecoration(labelText: 'Contraseña'),
                obscureText: true,
                validator: Validators.required,
              ),
              SizedBox(height: 12),
              ElevatedButton(
                onPressed: loading ? null : login,
                child: loading
                    ? CircularProgressIndicator(color: Colors.white)
                    : Text('Ingresar'),
              ),
              TextButton(
                onPressed: () {
                  // recuperar contraseña: abrir link o implementar endpoint
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Función recuperar contraseña no implementada',
                      ),
                    ),
                  );
                },
                child: Text('Recuperar contraseña'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
