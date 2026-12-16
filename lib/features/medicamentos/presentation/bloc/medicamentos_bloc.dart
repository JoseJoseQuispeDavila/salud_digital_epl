import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/medicamentos_repository.dart';
import '../../domain/medicamento.dart';

sealed class MedicamentosEvento {}

final class CargarMedicamentos extends MedicamentosEvento {}

final class CrearMedicamento extends MedicamentosEvento {
  CrearMedicamento(this.medicamento);
  final Medicamento medicamento;
}

final class ActualizarMedicamento extends MedicamentosEvento {
  ActualizarMedicamento(this.medicamento);
  final Medicamento medicamento;
}

final class EliminarMedicamento extends MedicamentosEvento {
  EliminarMedicamento(this.id);
  final String id;
}

final class MedicamentosCambiaron extends MedicamentosEvento {
  MedicamentosCambiaron(this.medicamentos);
  final List<Medicamento> medicamentos;
}

final class MedicamentosFallaron extends MedicamentosEvento {}

sealed class MedicamentosEstado {}

final class MedicamentosInicial extends MedicamentosEstado {}

final class MedicamentosCargando extends MedicamentosEstado {}

final class MedicamentosCargados extends MedicamentosEstado {
  MedicamentosCargados(this.medicamentos);
  final List<Medicamento> medicamentos;
}

final class MedicamentosError extends MedicamentosEstado {
  MedicamentosError(this.mensaje);
  final String mensaje;
}

class MedicamentosBloc extends Bloc<MedicamentosEvento, MedicamentosEstado> {
  MedicamentosBloc(this._repositorio) : super(MedicamentosInicial()) {
    on<CargarMedicamentos>((event, emit) {
      emit(MedicamentosCargando());
      _suscripcion?.cancel();
      _suscripcion = _repositorio.observar().listen(
        (medicamentos) => add(MedicamentosCambiaron(medicamentos)),
        onError: (Object error) => add(MedicamentosFallaron()),
      );
    });
    on<MedicamentosCambiaron>(
      (event, emit) => emit(MedicamentosCargados(event.medicamentos)),
    );
    on<MedicamentosFallaron>(
      (event, emit) => emit(
        MedicamentosError('No se pudieron cargar los medicamentos. Reintenta.'),
      ),
    );
    on<CrearMedicamento>((event, emit) async {
      try {
        await _repositorio.crear(event.medicamento);
      } catch (_) {
        emit(
          MedicamentosError('No se pudo guardar el medicamento. Reintenta.'),
        );
      }
    });
    on<ActualizarMedicamento>((event, emit) async {
      try {
        await _repositorio.actualizar(event.medicamento);
      } catch (_) {
        emit(
          MedicamentosError('No se pudo actualizar el medicamento. Reintenta.'),
        );
      }
    });
    on<EliminarMedicamento>((event, emit) async {
      try {
        await _repositorio.eliminar(event.id);
      } catch (_) {
        emit(
          MedicamentosError('No se pudo eliminar el medicamento. Reintenta.'),
        );
      }
    });
    add(CargarMedicamentos());
  }

  final MedicamentosRepository _repositorio;
  StreamSubscription<List<Medicamento>>? _suscripcion;

  @override
  Future<void> close() async {
    await _suscripcion?.cancel();
    return super.close();
  }
}
