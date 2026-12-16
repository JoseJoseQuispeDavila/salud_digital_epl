import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/fechas.dart';
import '../../../citas/presentation/bloc/citas_bloc.dart';
import '../../../medicamentos/presentation/bloc/medicamentos_bloc.dart';
import '../../domain/resumen_tablero.dart';

class TableroPage extends StatelessWidget {
  const TableroPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Tablero')),
    body: SafeArea(
      child: BlocBuilder<CitasBloc, CitasEstado>(
        builder: (context, estadoCitas) => BlocBuilder<MedicamentosBloc, MedicamentosEstado>(
          builder: (context, estadoMedicamentos) {
            if (estadoCitas is CitasCargando ||
                estadoMedicamentos is MedicamentosCargando ||
                estadoCitas is CitasInicial ||
                estadoMedicamentos is MedicamentosInicial) {
              return const Center(child: CircularProgressIndicator());
            }
            if (estadoCitas is CitasError ||
                estadoMedicamentos is MedicamentosError) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                    'No se pudo cargar el resumen. Revisa Citas y Medicamentos.',
                  ),
                ),
              );
            }
            final citas = (estadoCitas as CitasCargadas).citas;
            final medicamentos =
                (estadoMedicamentos as MedicamentosCargados).medicamentos;
            final resumen = ResumenTablero.calcular(
              citas: citas,
              medicamentos: medicamentos,
            );
            final cita = resumen.proximaCita;
            final medicamento = resumen.proximoMedicamento;
            return ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text(
                  'Lo próximo',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Próxima cita',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          cita == null
                              ? 'No tienes citas programadas próximas.'
                              : '${cita.especialidad}: ${formatearFechaHora(cita.fechaHora)}',
                        ),
                      ],
                    ),
                  ),
                ),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Próximo medicamento',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          medicamento == null
                              ? 'No tienes medicamentos activos.'
                              : '${medicamento.nombre}, ${medicamento.dosis}: ${formatearFechaHora(medicamento.proximaToma)}',
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  '${citas.length} citas y ${medicamentos.length} medicamentos registrados.',
                ),
                const SizedBox(height: 16),
                const Text(
                  'Esta información organiza tus registros y no reemplaza las indicaciones de un profesional de salud.',
                ),
              ],
            );
          },
        ),
      ),
    ),
  );
}
