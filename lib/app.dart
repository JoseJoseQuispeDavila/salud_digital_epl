import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'app_router.dart';
import 'core/theme/app_theme.dart';
import 'firebase_bootstrap.dart';
import 'features/auth/data/auth_firebase_repository.dart';
import 'features/auth/data/auth_memoria_repository.dart';
import 'features/auth/data/auth_repository.dart';
import 'features/auth/presentation/bloc/sesion_bloc.dart';

/// Raíz de la aplicación «Salud Digital».
///
/// En el kit de arranque solo monta el [MaterialApp.router] con los cuatro
/// temas, la localización es_PE y el router de rutas placeholder. No crea
/// bloques, repositorios ni proveedores: el estudiante los incorpora en los
/// bloques B2–B4 de la guía (auth, sesión, citas, medicamentos y tablero).
///
/// [resultadoFirebase] viaja hasta las pantallas placeholder para mostrar el
/// aviso de configuración cuando Firebase no está inicializado.
class AppSalud extends StatefulWidget {
  const AppSalud({
    super.key,
    this.resultadoFirebase = ResultadoFirebase.noConfigurado,
  });

  final ResultadoFirebase resultadoFirebase;

  @override
  State<AppSalud> createState() => _AppSaludState();
}

class _AppSaludState extends State<AppSalud> {
  late final AppRouter _router;
  late final AuthRepository _authRepository;
  late final SesionBloc _sesionBloc;

  @override
  void initState() {
    super.initState();
    _authRepository = widget.resultadoFirebase.inicializado
        ? AuthFirebaseRepository(FirebaseAuth.instance)
        : AuthMemoriaRepository();
    _sesionBloc = SesionBloc(_authRepository);
    _router = AppRouter(
      resultadoFirebase: widget.resultadoFirebase,
      sesionBloc: _sesionBloc,
    );
  }

  @override
  void dispose() {
    _router.router.dispose();
    _router.refresh.dispose();
    _sesionBloc.close();
    if (_authRepository case final AuthMemoriaRepository memoria) {
      memoria.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _sesionBloc,
      child: MaterialApp.router(
        title: 'Salud Digital',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.claro,
        darkTheme: AppTheme.oscuro,
        highContrastTheme: AppTheme.altoContrasteClaro,
        highContrastDarkTheme: AppTheme.altoContrasteOscuro,
        themeMode: ThemeMode.system,
        routerConfig: _router.router,
        locale: const Locale('es', 'PE'),
        supportedLocales: const [Locale('es', 'PE')],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
      ),
    );
  }
}
