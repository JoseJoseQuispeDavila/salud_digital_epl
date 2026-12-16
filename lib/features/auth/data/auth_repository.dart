import '../domain/usuario.dart';

abstract interface class AuthRepository {
  Usuario? get actual;
  Stream<Usuario?> cambios();
  Future<void> iniciarSesion(String correo, String contrasena);
  Future<void> registrar(String correo, String contrasena);
  Future<void> cerrarSesion();
}
