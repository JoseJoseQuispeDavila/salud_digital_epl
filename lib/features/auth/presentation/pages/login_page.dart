import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/validadores.dart';
import '../../../../firebase_bootstrap.dart';
import '../bloc/sesion_bloc.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.resultadoFirebase});
  final ResultadoFirebase resultadoFirebase;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _form = GlobalKey<FormState>();
  final _correo = TextEditingController();
  final _contrasena = TextEditingController();
  final _confirmacion = TextEditingController();
  bool _registro = false;
  bool _ocultar = true;

  @override
  void dispose() {
    _correo.dispose();
    _contrasena.dispose();
    _confirmacion.dispose();
    super.dispose();
  }

  void _enviar() {
    if (!_form.currentState!.validate()) return;
    if (_registro) {
      context.read<SesionBloc>().add(
        RegistrarUsuario(_correo.text.trim(), _contrasena.text),
      );
    } else {
      context.read<SesionBloc>().add(
        IniciarSesion(_correo.text.trim(), _contrasena.text),
      );
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Salud Digital')),
    body: SafeArea(
      child: BlocBuilder<SesionBloc, SesionEstado>(
        builder: (context, estado) {
          final cargando =
              estado is SesionIniciando || estado is SesionRegistrando;
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _form,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        _registro ? 'Crear cuenta' : 'Iniciar sesión',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 16),
                      if (!widget.resultadoFirebase.inicializado)
                        const Padding(
                          padding: EdgeInsets.only(bottom: 16),
                          child: Text(
                            'Modo de demostración local: los datos se borran al cerrar la app. Usa solo datos ficticios.',
                          ),
                        ),
                      TextFormField(
                        controller: _correo,
                        keyboardType: TextInputType.emailAddress,
                        autofillHints: const [AutofillHints.email],
                        decoration: const InputDecoration(
                          labelText: 'Correo electrónico',
                        ),
                        validator: Validadores.correo,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _contrasena,
                        obscureText: _ocultar,
                        autofillHints: [
                          _registro
                              ? AutofillHints.newPassword
                              : AutofillHints.password,
                        ],
                        decoration: InputDecoration(
                          labelText: 'Contraseña',
                          suffixIcon: IconButton(
                            tooltip: _ocultar
                                ? 'Mostrar contraseña'
                                : 'Ocultar contraseña',
                            onPressed: () =>
                                setState(() => _ocultar = !_ocultar),
                            icon: Icon(
                              _ocultar
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                          ),
                        ),
                        validator: Validadores.contrasena,
                      ),
                      if (_registro) ...[
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _confirmacion,
                          obscureText: _ocultar,
                          decoration: const InputDecoration(
                            labelText: 'Repite la contraseña',
                          ),
                          validator: (valor) =>
                              Validadores.confirmacion(valor, _contrasena.text),
                        ),
                      ],
                      if (estado is SesionError) ...[
                        const SizedBox(height: 12),
                        Semantics(
                          liveRegion: true,
                          child: Text(
                            estado.mensaje,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 20),
                      if (cargando)
                        const Center(child: CircularProgressIndicator())
                      else
                        FilledButton(
                          onPressed: _enviar,
                          child: Text(_registro ? 'Registrarme' : 'Entrar'),
                        ),
                      TextButton(
                        onPressed: cargando
                            ? null
                            : () => setState(() => _registro = !_registro),
                        child: Text(
                          _registro ? 'Ya tengo cuenta' : 'Crear una cuenta',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    ),
  );
}
