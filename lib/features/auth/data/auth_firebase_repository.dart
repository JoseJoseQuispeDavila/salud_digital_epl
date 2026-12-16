import 'package:firebase_auth/firebase_auth.dart' as firebase;

import '../domain/usuario.dart';
import 'auth_repository.dart';

class AuthFirebaseRepository implements AuthRepository {
  AuthFirebaseRepository(this._auth);

  final firebase.FirebaseAuth _auth;

  Usuario? _convertir(firebase.User? user) => user == null
      ? null
      : Usuario(
          id: user.uid,
          correo: user.email ?? '',
          nombre: user.displayName,
        );

  @override
  Usuario? get actual => _convertir(_auth.currentUser);

  @override
  Stream<Usuario?> cambios() => _auth.authStateChanges().map(_convertir);

  @override
  Future<void> iniciarSesion(String correo, String contrasena) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: correo,
        password: contrasena,
      );
    } on firebase.FirebaseAuthException catch (error) {
      throw Exception(_mensaje(error.code));
    }
  }

  @override
  Future<void> registrar(String correo, String contrasena) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: correo,
        password: contrasena,
      );
    } on firebase.FirebaseAuthException catch (error) {
      throw Exception(_mensaje(error.code));
    }
  }

  @override
  Future<void> cerrarSesion() => _auth.signOut();

  String _mensaje(String code) => switch (code) {
    'email-already-in-use' => 'Este correo ya tiene una cuenta.',
    'invalid-email' => 'Revisa el formato del correo.',
    'weak-password' => 'Usa una contraseña más segura.',
    'user-not-found' ||
    'wrong-password' ||
    'invalid-credential' => 'Correo o contraseña incorrectos.',
    'network-request-failed' => 'Revisa tu conexión e inténtalo de nuevo.',
    'too-many-requests' => 'Espera unos minutos e inténtalo de nuevo.',
    _ => 'No se pudo acceder. Inténtalo de nuevo.',
  };
}
