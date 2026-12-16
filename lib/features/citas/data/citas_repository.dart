import '../domain/cita.dart';

abstract interface class CitasRepository {
  Stream<List<Cita>> observar();
  Future<void> crear(Cita cita);
  Future<void> actualizar(Cita cita);
  Future<void> eliminar(String id);
}
