import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/fechas.dart';
import '../../domain/cita.dart';
import '../bloc/citas_bloc.dart';

class CitasPage extends StatelessWidget {
  const CitasPage({super.key});

  Future<void> _editar(BuildContext context, [Cita? original]) async {
    final bloc = context.read<CitasBloc>();
    final cita = await showDialog<Cita>(
      context: context,
      builder: (_) => _FormularioCita(original: original),
    );
    if (cita == null) return;
    bloc.add(original == null ? CrearCita(cita) : ActualizarCita(cita));
  }

  Future<void> _eliminar(BuildContext context, Cita cita) async {
    final bloc = context.read<CitasBloc>();
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (dialogo) => AlertDialog(
        title: const Text('Eliminar cita'),
        content: Text('¿Eliminar la cita de ${cita.especialidad}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogo, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogo, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (confirmar == true) bloc.add(EliminarCita(cita.id));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Citas')),
    floatingActionButton: FloatingActionButton.extended(
      tooltip: 'Agregar cita',
      onPressed: () => _editar(context),
      icon: const Icon(Icons.add),
      label: const Text('Agregar cita'),
    ),
    body: SafeArea(
      child: BlocBuilder<CitasBloc, CitasEstado>(
        builder: (context, estado) {
          if (estado is CitasCargando || estado is CitasInicial) {
            return const Center(child: CircularProgressIndicator());
          }
          if (estado is CitasError) {
            return Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Semantics(liveRegion: true, child: Text(estado.mensaje)),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: () =>
                          context.read<CitasBloc>().add(CargarCitas()),
                      child: const Text('Reintentar'),
                    ),
                  ],
                ),
              ),
            );
          }
          final citas = (estado as CitasCargadas).citas;
          if (citas.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Aún no tienes citas. Pulsa Agregar cita para crear una.',
                ),
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
            itemCount: citas.length,
            itemBuilder: (context, index) {
              final cita = citas[index];
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        cita.especialidad,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      Text(formatearFechaHora(cita.fechaHora)),
                      Text(
                        cita.estado == EstadoCita.programada
                            ? 'Programada'
                            : 'Completada',
                      ),
                      if (cita.nota?.isNotEmpty == true) Text(cita.nota!),
                      Wrap(
                        spacing: 8,
                        children: [
                          TextButton.icon(
                            onPressed: () => _editar(context, cita),
                            icon: const Icon(Icons.edit_outlined),
                            label: const Text('Editar'),
                          ),
                          TextButton.icon(
                            onPressed: () => _eliminar(context, cita),
                            icon: const Icon(Icons.delete_outline),
                            label: const Text('Eliminar'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    ),
  );
}

class _FormularioCita extends StatefulWidget {
  const _FormularioCita({this.original});
  final Cita? original;

  @override
  State<_FormularioCita> createState() => _FormularioCitaState();
}

class _FormularioCitaState extends State<_FormularioCita> {
  final _form = GlobalKey<FormState>();
  late final TextEditingController _especialidad;
  late final TextEditingController _nota;
  late DateTime _fecha;
  late EstadoCita _estado;

  @override
  void initState() {
    super.initState();
    _especialidad = TextEditingController(text: widget.original?.especialidad);
    _nota = TextEditingController(text: widget.original?.nota);
    _fecha =
        widget.original?.fechaHora ??
        DateTime.now().add(const Duration(days: 1));
    _estado = widget.original?.estado ?? EstadoCita.programada;
  }

  @override
  void dispose() {
    _especialidad.dispose();
    _nota.dispose();
    super.dispose();
  }

  Future<void> _elegirFecha() async {
    final dia = await showDatePicker(
      context: context,
      initialDate: _fecha,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (dia == null || !mounted) return;
    final hora = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_fecha),
    );
    if (hora == null) return;
    setState(
      () => _fecha = DateTime(
        dia.year,
        dia.month,
        dia.day,
        hora.hour,
        hora.minute,
      ),
    );
  }

  void _guardar() {
    if (!_form.currentState!.validate()) return;
    Navigator.pop(
      context,
      Cita(
        id: widget.original?.id ?? '',
        especialidad: _especialidad.text.trim(),
        fechaHora: _fecha,
        nota: _nota.text.trim().isEmpty ? null : _nota.text.trim(),
        estado: _estado,
        creadoEn: widget.original?.creadoEn,
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Dialog(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 520),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _form,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                widget.original == null ? 'Nueva cita' : 'Editar cita',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _especialidad,
                decoration: const InputDecoration(labelText: 'Especialidad'),
                maxLength: 80,
                validator: (valor) => (valor ?? '').trim().isEmpty
                    ? 'Escribe la especialidad.'
                    : null,
              ),
              TextButton.icon(
                onPressed: _elegirFecha,
                icon: const Icon(Icons.calendar_today),
                label: Text('Fecha y hora: ${formatearFechaHora(_fecha)}'),
              ),
              TextFormField(
                controller: _nota,
                decoration: const InputDecoration(labelText: 'Nota (opcional)'),
                maxLines: 2,
              ),
              DropdownButtonFormField<EstadoCita>(
                isExpanded: true,
                initialValue: _estado,
                decoration: const InputDecoration(labelText: 'Estado'),
                items: const [
                  DropdownMenuItem(
                    value: EstadoCita.programada,
                    child: Text('Programada'),
                  ),
                  DropdownMenuItem(
                    value: EstadoCita.completada,
                    child: Text('Completada'),
                  ),
                ],
                onChanged: (valor) {
                  if (valor != null) setState(() => _estado = valor);
                },
              ),
              const SizedBox(height: 20),
              Wrap(
                alignment: WrapAlignment.end,
                spacing: 8,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancelar'),
                  ),
                  FilledButton(
                    onPressed: _guardar,
                    child: const Text('Guardar'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
