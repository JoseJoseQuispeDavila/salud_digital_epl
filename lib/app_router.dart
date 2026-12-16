import 'package:go_router/go_router.dart';

import 'core/pages/pagina_error.dart';
import 'features/auth/presentation/bloc/sesion_bloc.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/pages/splash_page.dart';
import 'features/perfil/presentation/pages/perfil_page.dart';
import 'features/citas/presentation/pages/citas_page.dart';
import 'features/medicamentos/presentation/pages/medicamentos_page.dart';
import 'features/tablero/presentation/pages/tablero_page.dart';
import 'firebase_bootstrap.dart';
import 'home_shell.dart';
import 'router_refresh.dart';

class AppRouter {
  AppRouter({required this.resultadoFirebase, required this.sesionBloc})
    : refresh = RouterRefresh(sesionBloc);

  final ResultadoFirebase resultadoFirebase;
  final SesionBloc sesionBloc;
  final RouterRefresh refresh;

  late final GoRouter router = GoRouter(
    initialLocation: '/',
    refreshListenable: refresh,
    redirect: (context, state) {
      final ruta = state.uri.path;
      const conocidas = {
        '/',
        '/acceso',
        '/tablero',
        '/citas',
        '/medicamentos',
        '/perfil',
      };
      if (!conocidas.contains(ruta)) return null;
      final estado = sesionBloc.state;
      if (estado is SesionVerificando) return ruta == '/' ? null : '/';
      if (estado is SesionConUsuario) {
        return ruta == '/' || ruta == '/acceso' ? '/tablero' : null;
      }
      return ruta == '/acceso' ? null : '/acceso';
    },
    routes: [
      GoRoute(path: '/', builder: (_, _) => const SplashPage()),
      GoRoute(
        path: '/acceso',
        builder: (_, _) => LoginPage(resultadoFirebase: resultadoFirebase),
      ),
      ShellRoute(
        builder: (_, _, child) =>
            HomeShell(resultadoFirebase: resultadoFirebase, child: child),
        routes: [
          GoRoute(path: '/tablero', builder: (_, _) => const TableroPage()),
          GoRoute(path: '/citas', builder: (_, _) => const CitasPage()),
          GoRoute(
            path: '/medicamentos',
            builder: (_, _) => const MedicamentosPage(),
          ),
          GoRoute(
            path: '/perfil',
            builder: (_, _) => PerfilPage(resultadoFirebase: resultadoFirebase),
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) =>
        PaginaError(ubicacion: state.uri.toString()),
  );
}
