// lib/main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app_routes.dart';
import 'screens/home_screen.dart';
import 'services/api_service.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class SessionProvider with ChangeNotifier {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  String? _token;
  String? get token => _token;

  Future<void> loadToken() async {
    _token = await _storage.read(key: 'token');
    notifyListeners();
  }

  Future<void> saveToken(String token) async {
    _token = token;
    await _storage.write(key: 'token', value: token);
    notifyListeners();
  }

  Future<void> clear() async {
    _token = null;
    await _storage.delete(key: 'token');
    notifyListeners();
  }

  bool get isLoggedIn => _token != null;
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SessionProvider()..loadToken(),
      child: MaterialApp(
        title: 'Medio Ambiente RD',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(primarySwatch: Colors.green),

        // 👇 Aseguramos que cargue HomeScreen primero
        home: HomeScreen(),

        // Si quieres usar rutas, igual dejo esto preparado
        routes: AppRoutes.routes,
      ),
    );
  }
}
