import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/citas_repository.dart';
import '../../domain/cita.dart';

sealed class CitasEvento {}

final class CargarCitas extends CitasEvento {}

final class CrearCita extends CitasEvento {
  CrearCita(this.cita);
  final Cita cita;
}

final class ActualizarCita extends CitasEvento {
  ActualizarCita(this.cita);
  final Cita cita;
}

final class EliminarCita extends CitasEvento {
  EliminarCita(this.id);
  final String id;
}

final class CitasCambiaron extends CitasEvento {
  CitasCambiaron(this.citas);
  final List<Cita> citas;
}

final class CitasFallaron extends CitasEvento {}

sealed class CitasEstado {}

final class CitasInicial extends CitasEstado {}

final class CitasCargando extends CitasEstado {}

final class CitasCargadas extends CitasEstado {
  CitasCargadas(this.citas);
  final List<Cita> citas;
}

final class CitasError extends CitasEstado {
  CitasError(this.mensaje);
  final String mensaje;
}

class CitasBloc extends Bloc<CitasEvento, CitasEstado> {
  CitasBloc(this._repositorio) : super(CitasInicial()) {
    on<CargarCitas>((event, emit) {
      emit(CitasCargando());
      _suscripcion?.cancel();
      _suscripcion = _repositorio.observar().listen(
        (citas) => add(CitasCambiaron(citas)),
        onError: (Object error) => add(CitasFallaron()),
      );
    });
    on<CitasCambiaron>((event, emit) => emit(CitasCargadas(event.citas)));
    on<CitasFallaron>(
      (event, emit) =>
          emit(CitasError('No se pudieron cargar las citas. Reintenta.')),
    );
    on<CrearCita>((event, emit) async {
      try {
        await _repositorio.crear(event.cita);
      } catch (_) {
        emit(CitasError('No se pudo guardar la cita. Reintenta.'));
      }
    });
    on<ActualizarCita>((event, emit) async {
      try {
        await _repositorio.actualizar(event.cita);
      } catch (_) {
        emit(CitasError('No se pudo actualizar la cita. Reintenta.'));
      }
    });
    on<EliminarCita>((event, emit) async {
      try {
        await _repositorio.eliminar(event.id);
      } catch (_) {
        emit(CitasError('No se pudo eliminar la cita. Reintenta.'));
      }
    });
    add(CargarCitas());
  }

  final CitasRepository _repositorio;
  StreamSubscription<List<Cita>>? _suscripcion;

  @override
  Future<void> close() async {
    await _suscripcion?.cancel();
    return super.close();
  }
}
