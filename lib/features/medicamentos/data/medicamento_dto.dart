import 'package:cloud_firestore/cloud_firestore.dart';

import '../domain/medicamento.dart';

class MedicamentoDto {
  const MedicamentoDto._();

  static Medicamento desdeDocumento(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data()!;
    return Medicamento(
      id: doc.id,
      nombre: data['nombre'] as String,
      dosis: data['dosis'] as String,
      proximaToma: (data['proximaToma'] as Timestamp).toDate(),
      frecuenciaHoras: data['frecuenciaHoras'] as int,
      activo: data['activo'] as bool,
      creadoEn: (data['creadoEn'] as Timestamp?)?.toDate(),
    );
  }

  static Map<String, dynamic> paraCrear(Medicamento medicamento) => {
    'nombre': medicamento.nombre,
    'dosis': medicamento.dosis,
    'proximaToma': Timestamp.fromDate(medicamento.proximaToma),
    'frecuenciaHoras': medicamento.frecuenciaHoras,
    'activo': medicamento.activo,
    'creadoEn': FieldValue.serverTimestamp(),
    'actualizadoEn': FieldValue.serverTimestamp(),
  };

  static Map<String, dynamic> paraActualizar(Medicamento medicamento) => {
    'nombre': medicamento.nombre,
    'dosis': medicamento.dosis,
    'proximaToma': Timestamp.fromDate(medicamento.proximaToma),
    'frecuenciaHoras': medicamento.frecuenciaHoras,
    'activo': medicamento.activo,
    'actualizadoEn': FieldValue.serverTimestamp(),
  };
}
