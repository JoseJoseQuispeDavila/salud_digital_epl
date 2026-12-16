import 'dart:async';

import '../domain/cita.dart';
import 'citas_repository.dart';

class MemoriaCitasRepository implements CitasRepository {
  final _cambios = StreamController<List<Cita>>.broadcast();
  final _citas = <Cita>[];
  int _siguienteId = 1;

  @override
  Stream<List<Cita>> observar() => Stream<List<Cita>>.multi((controller) {
    controller.add(List.unmodifiable(_citas));
    final suscripcion = _cambios.stream.listen(controller.add);
    controller.onCancel = suscripcion.cancel;
  });

  void _notificar() {
    _citas.sort((a, b) => a.fechaHora.compareTo(b.fechaHora));
    _cambios.add(List.unmodifiable(_citas));
  }

  @override
  Future<void> crear(Cita cita) async {
    _citas.add(
      Cita(
        id: 'local-${_siguienteId++}',
        especialidad: cita.especialidad,
        fechaHora: cita.fechaHora,
        nota: cita.nota,
        estado: cita.estado,
        creadoEn: DateTime.now(),
      ),
    );
    _notificar();
  }

  @override
  Future<void> actualizar(Cita cita) async {
    final indice = _citas.indexWhere((item) => item.id == cita.id);
    if (indice < 0) throw StateError('No se encontró la cita.');
    _citas[indice] = cita;
    _notificar();
  }

  @override
  Future<void> eliminar(String id) async {
    _citas.removeWhere((item) => item.id == id);
    _notificar();
  }

  Future<void> dispose() => _cambios.close();
}
