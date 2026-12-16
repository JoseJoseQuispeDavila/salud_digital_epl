import 'package:cloud_firestore/cloud_firestore.dart';

import '../domain/cita.dart';

class CitaDto {
  const CitaDto._();

  static Cita desdeDocumento(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return Cita(
      id: doc.id,
      especialidad: data['especialidad'] as String,
      fechaHora: (data['fechaHora'] as Timestamp).toDate(),
      nota: data['nota'] as String?,
      estado: EstadoCita.values.byName(data['estado'] as String),
      creadoEn: (data['creadoEn'] as Timestamp?)?.toDate(),
    );
  }

  static Map<String, dynamic> paraCrear(Cita cita) => {
    'especialidad': cita.especialidad,
    'fechaHora': Timestamp.fromDate(cita.fechaHora),
    'nota': cita.nota,
    'estado': cita.estado.name,
    'creadoEn': FieldValue.serverTimestamp(),
    'actualizadoEn': FieldValue.serverTimestamp(),
  };

  static Map<String, dynamic> paraActualizar(Cita cita) => {
    'especialidad': cita.especialidad,
    'fechaHora': Timestamp.fromDate(cita.fechaHora),
    'nota': cita.nota,
    'estado': cita.estado.name,
    'actualizadoEn': FieldValue.serverTimestamp(),
  };
}
