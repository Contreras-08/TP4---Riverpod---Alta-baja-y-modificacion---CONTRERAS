import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/usuario.dart';

class AuthNotifier extends StateNotifier<Usuario?> {
  AuthNotifier() : super(null);

  final List<Usuario> _registrados = [
    Usuario(
      nombre: 'TOMASCONTRERAS',
      email: 'tomascontreras@email.com',
      password: 'tomascontreras',
    ),
  ];

  String? registrar({
    required String nombre,
    required String email,
    required String password,
    required String confirmPassword,
  }) {
    if (nombre.trim().isEmpty) return 'Ingresá tu nombre';
    if (email.trim().isEmpty) return 'Ingresá tu email';
    if (!email.contains('@') || !email.contains('.')) {
      return 'El email no es válido';
    }
    if (password.length < 6) return 'La contraseña debe tener al menos 6 caracteres';
    if (password != confirmPassword) return 'Las contraseñas no coinciden';

    final existe = _registrados.any(
      (u) => u.email.toLowerCase() == email.toLowerCase(),
    );
    if (existe) return 'Ya existe un usuario con ese email';

    final nuevo = Usuario(nombre: nombre, email: email, password: password);
    _registrados.add(nuevo);
    state = nuevo;
    return null;
  }

  String? login({required String email, required String password}) {
    if (email.trim().isEmpty) return 'Ingresá tu email';
    if (password.trim().isEmpty) return 'Ingresá tu contraseña';

    try {
      final usuario = _registrados.firstWhere(
        (u) => u.email.toLowerCase() == email.toLowerCase() && u.password == password,
      );
      state = usuario;
      return null;
    } catch (_) {
      return 'Email o contraseña incorrectos';
    }
  }

  void logout() {
    state = null;
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, Usuario?>((ref) {
  return AuthNotifier();
});
