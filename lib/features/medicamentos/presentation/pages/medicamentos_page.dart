import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/fechas.dart';
import '../../domain/medicamento.dart';
import '../bloc/medicamentos_bloc.dart';

class MedicamentosPage extends StatelessWidget {
  const MedicamentosPage({super.key});

  Future<void> _editar(BuildContext context, [Medicamento? original]) async {
    final bloc = context.read<MedicamentosBloc>();
    final medicamento = await showDialog<Medicamento>(
      context: context,
      builder: (_) => _FormularioMedicamento(original: original),
    );
    if (medicamento == null) return;
    bloc.add(
      original == null
          ? CrearMedicamento(medicamento)
          : ActualizarMedicamento(medicamento),
    );
  }

  Future<void> _eliminar(BuildContext context, Medicamento medicamento) async {
    final bloc = context.read<MedicamentosBloc>();
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (dialogo) => AlertDialog(
        title: const Text('Eliminar medicamento'),
        content: Text('¿Eliminar ${medicamento.nombre}?'),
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
    if (confirmar == true) bloc.add(EliminarMedicamento(medicamento.id));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Medicamentos')),
    floatingActionButton: FloatingActionButton.extended(
      tooltip: 'Agregar medicamento',
      onPressed: () => _editar(context),
      icon: const Icon(Icons.add),
      label: const Text('Agregar medicamento'),
    ),
    body: SafeArea(
      child: BlocBuilder<MedicamentosBloc, MedicamentosEstado>(
        builder: (context, estado) {
          if (estado is MedicamentosCargando || estado is MedicamentosInicial) {
            return const Center(child: CircularProgressIndicator());
          }
          if (estado is MedicamentosError) {
            return Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Semantics(liveRegion: true, child: Text(estado.mensaje)),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: () => context.read<MedicamentosBloc>().add(
                        CargarMedicamentos(),
                      ),
                      child: const Text('Reintentar'),
                    ),
                  ],
                ),
              ),
            );
          }
          final medicamentos = (estado as MedicamentosCargados).medicamentos;
          if (medicamentos.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Aún no tienes medicamentos. Pulsa Agregar medicamento para crear uno.',
                ),
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
            itemCount: medicamentos.length,
            itemBuilder: (context, index) {
              final medicamento = medicamentos[index];
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        medicamento.nombre,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      Text('Dosis registrada: ${medicamento.dosis}'),
                      Text(
                        'Próxima toma: ${formatearFechaHora(medicamento.proximaToma)}',
                      ),
                      Text(
                        'Cada ${medicamento.frecuenciaHoras} horas · ${medicamento.activo ? 'Activo' : 'Inactivo'}',
                      ),
                      Wrap(
                        spacing: 8,
                        children: [
                          TextButton.icon(
                            onPressed: () => _editar(context, medicamento),
                            icon: const Icon(Icons.edit_outlined),
                            label: const Text('Editar'),
                          ),
                          TextButton.icon(
                            onPressed: () => _eliminar(context, medicamento),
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

class _FormularioMedicamento extends StatefulWidget {
  const _FormularioMedicamento({this.original});
  final Medicamento? original;

  @override
  State<_FormularioMedicamento> createState() => _FormularioMedicamentoState();
}

class _FormularioMedicamentoState extends State<_FormularioMedicamento> {
  final _form = GlobalKey<FormState>();
  late final TextEditingController _nombre;
  late final TextEditingController _dosis;
  late DateTime _fecha;
  late int _frecuencia;
  late bool _activo;

  @override
  void initState() {
    super.initState();
    _nombre = TextEditingController(text: widget.original?.nombre);
    _dosis = TextEditingController(text: widget.original?.dosis);
    _fecha =
        widget.original?.proximaToma ??
        DateTime.now().add(const Duration(hours: 8));
    _frecuencia = widget.original?.frecuenciaHoras ?? 8;
    _activo = widget.original?.activo ?? true;
  }

  @override
  void dispose() {
    _nombre.dispose();
    _dosis.dispose();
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
      Medicamento(
        id: widget.original?.id ?? '',
        nombre: _nombre.text.trim(),
        dosis: _dosis.text.trim(),
        proximaToma: _fecha,
        frecuenciaHoras: _frecuencia,
        activo: _activo,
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
                widget.original == null
                    ? 'Nuevo medicamento'
                    : 'Editar medicamento',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nombre,
                decoration: const InputDecoration(
                  labelText: 'Nombre del medicamento',
                ),
                maxLength: 80,
                validator: (valor) =>
                    (valor ?? '').trim().isEmpty ? 'Escribe el nombre.' : null,
              ),
              TextFormField(
                controller: _dosis,
                decoration: const InputDecoration(labelText: 'Dosis indicada'),
                maxLength: 40,
                validator: (valor) => (valor ?? '').trim().isEmpty
                    ? 'Escribe la dosis indicada.'
                    : null,
              ),
              TextButton.icon(
                onPressed: _elegirFecha,
                icon: const Icon(Icons.schedule),
                label: Text('Próxima toma: ${formatearFechaHora(_fecha)}'),
              ),
              DropdownButtonFormField<int>(
                isExpanded: true,
                initialValue: _frecuencia,
                decoration: const InputDecoration(labelText: 'Frecuencia'),
                items: const [
                  DropdownMenuItem(value: 8, child: Text('Cada 8 horas')),
                  DropdownMenuItem(value: 12, child: Text('Cada 12 horas')),
                  DropdownMenuItem(value: 24, child: Text('Cada 24 horas')),
                ],
                onChanged: (valor) {
                  if (valor != null) setState(() => _frecuencia = valor);
                },
              ),
              SwitchListTile(
                title: const Text('Activo'),
                value: _activo,
                onChanged: (valor) => setState(() => _activo = valor),
              ),
              const SizedBox(height: 12),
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
