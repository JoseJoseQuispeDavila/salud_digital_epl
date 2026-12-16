import 'package:cloud_firestore/cloud_firestore.dart';

import '../domain/cita.dart';
import 'cita_dto.dart';
import 'citas_repository.dart';

class FirestoreCitasRepository implements CitasRepository {
  FirestoreCitasRepository(FirebaseFirestore firestore, String uid)
    : _coleccion = firestore
          .collection('usuarios')
          .doc(uid)
          .collection('citas');

  final CollectionReference<Map<String, dynamic>> _coleccion;

  @override
  Stream<List<Cita>> observar() => _coleccion.snapshots().map((snapshot) {
    final citas = snapshot.docs.map(CitaDto.desdeDocumento).toList();
    citas.sort((a, b) => a.fechaHora.compareTo(b.fechaHora));
    return citas;
  });

  @override
  Future<void> crear(Cita cita) async {
    await _coleccion.add(CitaDto.paraCrear(cita));
  }

  @override
  Future<void> actualizar(Cita cita) =>
      _coleccion.doc(cita.id).update(CitaDto.paraActualizar(cita));

  @override
  Future<void> eliminar(String id) => _coleccion.doc(id).delete();
}
