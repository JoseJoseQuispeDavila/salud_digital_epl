import 'dart:async';

import '../domain/medicamento.dart';
import 'medicamentos_repository.dart';

class MemoriaMedicamentosRepository implements MedicamentosRepository {
  final _cambios = StreamController<List<Medicamento>>.broadcast();
  final _medicamentos = <Medicamento>[];
  int _siguienteId = 1;

  @override
  Stream<List<Medicamento>> observar() =>
      Stream<List<Medicamento>>.multi((controller) {
        controller.add(List.unmodifiable(_medicamentos));
        final suscripcion = _cambios.stream.listen(controller.add);
        controller.onCancel = suscripcion.cancel;
      });

  void _notificar() {
    _medicamentos.sort((a, b) => a.proximaToma.compareTo(b.proximaToma));
    _cambios.add(List.unmodifiable(_medicamentos));
  }

  @override
  Future<void> crear(Medicamento medicamento) async {
    _medicamentos.add(
      Medicamento(
        id: 'local-${_siguienteId++}',
        nombre: medicamento.nombre,
        dosis: medicamento.dosis,
        proximaToma: medicamento.proximaToma,
        frecuenciaHoras: medicamento.frecuenciaHoras,
        activo: medicamento.activo,
        creadoEn: DateTime.now(),
      ),
    );
    _notificar();
  }

  @override
  Future<void> actualizar(Medicamento medicamento) async {
    final indice = _medicamentos.indexWhere(
      (item) => item.id == medicamento.id,
    );
    if (indice < 0) throw StateError('No se encontró el medicamento.');
    _medicamentos[indice] = medicamento;
    _notificar();
  }

  @override
  Future<void> eliminar(String id) async {
    _medicamentos.removeWhere((item) => item.id == id);
    _notificar();
  }

  Future<void> dispose() => _cambios.close();
}
