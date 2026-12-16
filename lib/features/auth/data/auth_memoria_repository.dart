import 'dart:async';

import '../domain/usuario.dart';
import 'auth_repository.dart';

/// Contingencia local con datos ficticios. Se reinicia al cerrar la app.
class AuthMemoriaRepository implements AuthRepository {
  final _cambios = StreamController<Usuario?>.broadcast();
  Usuario? _actual;
  String? _correoRegistrado;
  String? _contrasenaRegistrada;

  @override
  Usuario? get actual => _actual;

  @override
  Stream<Usuario?> cambios() => Stream<Usuario?>.multi((controller) {
    controller.add(_actual);
    final suscripcion = _cambios.stream.listen(controller.add);
    controller.onCancel = suscripcion.cancel;
  });

  @override
  Future<void> iniciarSesion(String correo, String contrasena) async {
    if (correo != _correoRegistrado || contrasena != _contrasenaRegistrada) {
      throw Exception('Correo o contraseña incorrectos en esta demostración.');
    }
    _actual = Usuario(id: 'demo-local', correo: correo);
    _cambios.add(_actual);
  }

  @override
  Future<void> registrar(String correo, String contrasena) async {
    _correoRegistrado = correo;
    _contrasenaRegistrada = contrasena;
    _actual = Usuario(id: 'demo-local', correo: correo);
    _cambios.add(_actual);
  }

  @override
  Future<void> cerrarSesion() async {
    _actual = null;
    _cambios.add(null);
  }

  Future<void> dispose() => _cambios.close();
}
