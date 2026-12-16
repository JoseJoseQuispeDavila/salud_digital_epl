import 'package:cloud_firestore/cloud_firestore.dart';

import '../domain/medicamento.dart';
import 'medicamento_dto.dart';
import 'medicamentos_repository.dart';

class FirestoreMedicamentosRepository implements MedicamentosRepository {
  FirestoreMedicamentosRepository(FirebaseFirestore firestore, String uid)
    : _coleccion = firestore
          .collection('usuarios')
          .doc(uid)
          .collection('medicamentos');

  final CollectionReference<Map<String, dynamic>> _coleccion;

  @override
  Stream<List<Medicamento>> observar() =>
      _coleccion.snapshots().map((snapshot) {
        final medicamentos = snapshot.docs
            .map(MedicamentoDto.desdeDocumento)
            .toList();
        medicamentos.sort((a, b) => a.proximaToma.compareTo(b.proximaToma));
        return medicamentos;
      });

  @override
  Future<void> crear(Medicamento medicamento) async {
    await _coleccion.add(MedicamentoDto.paraCrear(medicamento));
  }

  @override
  Future<void> actualizar(Medicamento medicamento) => _coleccion
      .doc(medicamento.id)
      .update(MedicamentoDto.paraActualizar(medicamento));

  @override
  Future<void> eliminar(String id) => _coleccion.doc(id).delete();
}
