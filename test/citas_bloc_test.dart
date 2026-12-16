import 'package:flutter_test/flutter_test.dart';
import 'package:salud_digital_epl/features/citas/data/memoria_citas_repository.dart';
import 'package:salud_digital_epl/features/citas/domain/cita.dart';
import 'package:salud_digital_epl/features/citas/presentation/bloc/citas_bloc.dart';

void main() {
  test('CitasBloc refleja creación y eliminación del repositorio', () async {
    final repositorio = MemoriaCitasRepository();
    final bloc = CitasBloc(repositorio);
    await bloc.stream.firstWhere((estado) => estado is CitasCargadas);
    bloc.add(
      CrearCita(
        Cita(
          id: '',
          especialidad: 'Cardiología',
          fechaHora: DateTime(2026, 12, 18, 10),
          estado: EstadoCita.programada,
        ),
      ),
    );
    final conCita =
        await bloc.stream.firstWhere(
              (estado) => estado is CitasCargadas && estado.citas.length == 1,
            )
            as CitasCargadas;
    expect(conCita.citas.single.especialidad, 'Cardiología');
    bloc.add(EliminarCita(conCita.citas.single.id));
    final vacias =
        await bloc.stream.firstWhere(
              (estado) => estado is CitasCargadas && estado.citas.isEmpty,
            )
            as CitasCargadas;
    expect(vacias.citas, isEmpty);
    await bloc.close();
    await repositorio.dispose();
  });
}
