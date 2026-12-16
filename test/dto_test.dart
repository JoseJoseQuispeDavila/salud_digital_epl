import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:salud_digital_epl/features/citas/data/cita_dto.dart';
import 'package:salud_digital_epl/features/citas/domain/cita.dart';
import 'package:salud_digital_epl/features/medicamentos/data/medicamento_dto.dart';
import 'package:salud_digital_epl/features/medicamentos/domain/medicamento.dart';

void main() {
  test('DTO de cita convierte fecha y conserva creadoEn al editar', () {
    final cita = Cita(
      id: 'c1', especialidad: 'Cardiología',
      fechaHora: DateTime(2026, 12, 18, 10), estado: EstadoCita.programada,
    );
    final crear = CitaDto.paraCrear(cita);
    final actualizar = CitaDto.paraActualizar(cita);
    expect(crear['fechaHora'], isA<Timestamp>());
    expect(crear, contains('creadoEn'));
    expect(crear, contains('actualizadoEn'));
    expect(actualizar, isNot(contains('creadoEn')));
    expect(actualizar, contains('actualizadoEn'));
  });

  test('DTO de medicamento respeta campos y no cambia creadoEn', () {
    final medicamento = Medicamento(
      id: 'm1', nombre: 'Medicamento ficticio', dosis: 'Dosis registrada',
      proximaToma: DateTime(2026, 12, 18, 8), frecuenciaHoras: 8,
      activo: true,
    );
    final crear = MedicamentoDto.paraCrear(medicamento);
    final actualizar = MedicamentoDto.paraActualizar(medicamento);
    expect(crear['proximaToma'], isA<Timestamp>());
    expect(crear['frecuenciaHoras'], 8);
    expect(crear, contains('creadoEn'));
    expect(actualizar, isNot(contains('creadoEn')));
  });
}
