import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'features/auth/presentation/bloc/sesion_bloc.dart';
import 'features/citas/data/citas_repository.dart';
import 'features/citas/data/firestore_citas_repository.dart';
import 'features/citas/data/memoria_citas_repository.dart';
import 'features/citas/presentation/bloc/citas_bloc.dart';
import 'features/medicamentos/data/firestore_medicamentos_repository.dart';
import 'features/medicamentos/data/medicamentos_repository.dart';
import 'features/medicamentos/data/memoria_medicamentos_repository.dart';
import 'features/medicamentos/presentation/bloc/medicamentos_bloc.dart';
import 'firebase_bootstrap.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({
    super.key,
    required this.child,
    required this.resultadoFirebase,
  });
  final Widget child;
  final ResultadoFirebase resultadoFirebase;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  late final CitasRepository _citasRepository;
  late final MedicamentosRepository _medicamentosRepository;
  late final CitasBloc _citasBloc;
  late final MedicamentosBloc _medicamentosBloc;

  @override
  void initState() {
    super.initState();
    final estado = context.read<SesionBloc>().state as SesionConUsuario;
    final uid = estado.usuario.id;
    if (widget.resultadoFirebase.inicializado) {
      final firestore = FirebaseFirestore.instance;
      _citasRepository = FirestoreCitasRepository(firestore, uid);
      _medicamentosRepository = FirestoreMedicamentosRepository(firestore, uid);
    } else {
      _citasRepository = MemoriaCitasRepository();
      _medicamentosRepository = MemoriaMedicamentosRepository();
    }
    _citasBloc = CitasBloc(_citasRepository);
    _medicamentosBloc = MedicamentosBloc(_medicamentosRepository);
  }

  @override
  void dispose() {
    _citasBloc.close();
    _medicamentosBloc.close();
    if (_citasRepository case final MemoriaCitasRepository memoria) {
      memoria.dispose();
    }
    if (_medicamentosRepository
        case final MemoriaMedicamentosRepository memoria) {
      memoria.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const rutas = ['/tablero', '/citas', '/medicamentos', '/perfil'];
    final ruta = GoRouterState.of(context).uri.path;
    final indice = rutas.indexOf(ruta);
    return MultiBlocProvider(
      providers: [
        BlocProvider<CitasBloc>.value(value: _citasBloc),
        BlocProvider<MedicamentosBloc>.value(value: _medicamentosBloc),
      ],
      child: Scaffold(
        body: widget.child,
        bottomNavigationBar: NavigationBar(
          selectedIndex: indice < 0 ? 0 : indice,
          onDestinationSelected: (i) => context.go(rutas[i]),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              label: 'Tablero',
            ),
            NavigationDestination(
              icon: Icon(Icons.event_outlined),
              label: 'Citas',
            ),
            NavigationDestination(
              icon: Icon(Icons.medication_outlined),
              label: 'Medicinas',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              label: 'Perfil',
            ),
          ],
        ),
      ),
    );
  }
}
