import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../firebase_bootstrap.dart';
import '../../../auth/presentation/bloc/sesion_bloc.dart';

class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key, required this.resultadoFirebase});
  final ResultadoFirebase resultadoFirebase;

  @override
  Widget build(BuildContext context) {
    final estado = context.watch<SesionBloc>().state;
    final correo = estado is SesionConUsuario ? estado.usuario.correo : '';
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text('Cuenta: $correo'),
            const SizedBox(height: 12),
            Text(
              resultadoFirebase.inicializado
                  ? 'Datos guardados en Firebase.'
                  : 'Modo de demostración local. Los datos se borran al cerrar la app.',
            ),
            const SizedBox(height: 20),
            FilledButton.tonalIcon(
              onPressed: () => context.read<SesionBloc>().add(CerrarSesion()),
              icon: const Icon(Icons.logout),
              label: const Text('Cerrar sesión'),
            ),
            const SizedBox(height: 20),
            const Text(
              'Esta app organiza información. No reemplaza las indicaciones de un profesional de salud.',
            ),
          ],
        ),
      ),
    );
  }
}
