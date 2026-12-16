import '../domain/medicamento.dart';

abstract interface class MedicamentosRepository {
  Stream<List<Medicamento>> observar();
  Future<void> crear(Medicamento medicamento);
  Future<void> actualizar(Medicamento medicamento);
  Future<void> eliminar(String id);
}
