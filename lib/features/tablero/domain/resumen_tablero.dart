import '../../citas/domain/cita.dart';
import '../../medicamentos/domain/medicamento.dart';

class ResumenTablero {
  const ResumenTablero({this.proximaCita, this.proximoMedicamento});
  final Cita? proximaCita;
  final Medicamento? proximoMedicamento;

  static ResumenTablero calcular({
    required List<Cita> citas,
    required List<Medicamento> medicamentos,
    DateTime? ahora,
  }) {
    final fechaActual = ahora ?? DateTime.now();
    final futuras =
        citas
            .where(
              (cita) =>
                  cita.estado == EstadoCita.programada &&
                  cita.fechaHora.isAfter(fechaActual),
            )
            .toList()
          ..sort((a, b) => a.fechaHora.compareTo(b.fechaHora));
    final activos =
        medicamentos.where((medicamento) => medicamento.activo).toList()
          ..sort((a, b) => a.proximaToma.compareTo(b.proximaToma));
    return ResumenTablero(
      proximaCita: futuras.isEmpty ? null : futuras.first,
      proximoMedicamento: activos.isEmpty ? null : activos.first,
    );
  }
}
