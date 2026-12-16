import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/auth_repository.dart';
import '../../domain/usuario.dart';

sealed class SesionEvento {}

final class VerificarSesion extends SesionEvento {}

final class IniciarSesion extends SesionEvento {
  IniciarSesion(this.correo, this.contrasena);
  final String correo;
  final String contrasena;
}

final class RegistrarUsuario extends SesionEvento {
  RegistrarUsuario(this.correo, this.contrasena);
  final String correo;
  final String contrasena;
}

final class CerrarSesion extends SesionEvento {}

final class SesionCambiada extends SesionEvento {
  SesionCambiada(this.usuario);
  final Usuario? usuario;
}

sealed class SesionEstado {}

final class SesionVerificando extends SesionEstado {}

final class SesionIniciando extends SesionEstado {}

final class SesionRegistrando extends SesionEstado {}

final class SesionSinUsuario extends SesionEstado {}

final class SesionConUsuario extends SesionEstado {
  SesionConUsuario(this.usuario);
  final Usuario usuario;
}

final class SesionError extends SesionEstado {
  SesionError(this.mensaje);
  final String mensaje;
}

class SesionBloc extends Bloc<SesionEvento, SesionEstado> {
  SesionBloc(this._repositorio) : super(SesionVerificando()) {
    on<VerificarSesion>((event, emit) {
      emit(
        _repositorio.actual == null
            ? SesionSinUsuario()
            : SesionConUsuario(_repositorio.actual!),
      );
    });
    on<SesionCambiada>((event, emit) {
      emit(
        event.usuario == null
            ? SesionSinUsuario()
            : SesionConUsuario(event.usuario!),
      );
    });
    on<IniciarSesion>((event, emit) async {
      emit(SesionIniciando());
      try {
        await _repositorio.iniciarSesion(event.correo, event.contrasena);
        final usuario = _repositorio.actual;
        if (usuario != null) emit(SesionConUsuario(usuario));
      } catch (error) {
        emit(SesionError(_limpiar(error)));
      }
    });
    on<RegistrarUsuario>((event, emit) async {
      emit(SesionRegistrando());
      try {
        await _repositorio.registrar(event.correo, event.contrasena);
        final usuario = _repositorio.actual;
        if (usuario != null) emit(SesionConUsuario(usuario));
      } catch (error) {
        emit(SesionError(_limpiar(error)));
      }
    });
    on<CerrarSesion>((event, emit) async {
      try {
        await _repositorio.cerrarSesion();
        emit(SesionSinUsuario());
      } catch (error) {
        emit(SesionError('No se pudo cerrar sesión. Inténtalo de nuevo.'));
      }
    });
    _suscripcion = _repositorio.cambios().listen(
      (usuario) => add(SesionCambiada(usuario)),
      onError: (Object error) => add(SesionCambiada(null)),
    );
    add(VerificarSesion());
  }

  final AuthRepository _repositorio;
  late final StreamSubscription<Usuario?> _suscripcion;

  String _limpiar(Object error) =>
      error.toString().replaceFirst('Exception: ', '');

  @override
  Future<void> close() async {
    await _suscripcion.cancel();
    return super.close();
  }
}
