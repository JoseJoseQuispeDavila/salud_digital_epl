import 'package:flutter_test/flutter_test.dart';
import 'package:salud_digital_epl/features/citas/domain/cita.dart';
import 'package:salud_digital_epl/features/medicamentos/domain/medicamento.dart';
import 'package:salud_digital_epl/features/tablero/domain/resumen_tablero.dart';

void main() {
  test('elige cita futura programada y medicamento activo más próximo', () {
    final ahora = DateTime(2026, 12, 17, 16);
    final citas = [
      Cita(
        id: 'pasada',
        especialidad: 'Pasada',
        fechaHora: ahora.subtract(const Duration(days: 1)),
        estado: EstadoCita.programada,
      ),
      Cita(
        id: 'completada',
        especialidad: 'Completada',
        fechaHora: ahora.add(const Duration(hours: 1)),
        estado: EstadoCita.completada,
      ),
      Cita(
        id: 'futura',
        especialidad: 'Cardiología',
        fechaHora: ahora.add(const Duration(days: 1)),
        estado: EstadoCita.programada,
      ),
    ];
    final medicamentos = [
      Medicamento(
        id: 'inactivo',
        nombre: 'Ejemplo A',
        dosis: 'Registrada',
        proximaToma: ahora,
        frecuenciaHoras: 8,
        activo: false,
      ),
      Medicamento(
        id: 'activo',
        nombre: 'Ejemplo B',
        dosis: 'Registrada',
        proximaToma: ahora.add(const Duration(hours: 2)),
        frecuenciaHoras: 12,
        activo: true,
      ),
    ];
    final resumen = ResumenTablero.calcular(
      citas: citas,
      medicamentos: medicamentos,
      ahora: ahora,
    );
    expect(resumen.proximaCita?.id, 'futura');
    expect(resumen.proximoMedicamento?.id, 'activo');
  });

  test('sin registros válidos muestra ambos próximos vacíos', () {
    final resumen = ResumenTablero.calcular(
      citas: [],
      medicamentos: [],
      ahora: DateTime(2026),
    );
    expect(resumen.proximaCita, isNull);
    expect(resumen.proximoMedicamento, isNull);
  });
}
