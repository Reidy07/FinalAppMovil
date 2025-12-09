// lib/utils/validators.dart
class Validators {
  static String? required(String? v) =>
      v == null || v.isEmpty ? 'Requerido' : null;
  static String? email(String? v) =>
      v != null && v.contains('@') ? null : 'Correo inválido';
  static String? minLength(String? v, int n) =>
      v != null && v.length >= n ? null : 'Min $n caracteres';
}
