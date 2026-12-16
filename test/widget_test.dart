import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:salud_digital_epl/app.dart';
import 'package:salud_digital_epl/core/pages/pagina_error.dart';

GoRouter _routerDe(WidgetTester tester) {
  final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
  return app.routerConfig! as GoRouter;
}

void main() {
  testWidgets('sin sesión se muestra acceso y se protegen rutas', (
    tester,
  ) async {
    await tester.pumpWidget(const AppSalud());
    await tester.pumpAndSettle();
    expect(find.text('Iniciar sesión'), findsOneWidget);
    _routerDe(tester).go('/citas');
    await tester.pumpAndSettle();
    expect(find.text('Iniciar sesión'), findsOneWidget);
  });

  testWidgets('registro local, acceso y salida', (tester) async {
    await tester.pumpWidget(const AppSalud());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Crear una cuenta'));
    await tester.pump();
    await tester.enterText(find.byType(TextFormField).at(0), 'demo@ejemplo.pe');
    await tester.enterText(find.byType(TextFormField).at(1), 'contrasena123');
    await tester.enterText(find.byType(TextFormField).at(2), 'contrasena123');
    await tester.tap(find.text('Registrarme'));
    await tester.pumpAndSettle();
    expect(find.text('Tablero'), findsWidgets);
    _routerDe(tester).go('/perfil');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cerrar sesión'));
    await tester.pumpAndSettle();
    expect(find.text('Iniciar sesión'), findsOneWidget);
  });

  testWidgets('ruta desconocida muestra error público', (tester) async {
    await tester.pumpWidget(const AppSalud());
    await tester.pumpAndSettle();
    _routerDe(tester).go('/ruta-que-no-existe');
    await tester.pumpAndSettle();
    expect(find.byType(PaginaError), findsOneWidget);
  });

  testWidgets('flujo local permite crear, editar y eliminar ambos registros', (
    tester,
  ) async {
    await tester.pumpWidget(const AppSalud());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Crear una cuenta'));
    await tester.pump();
    await tester.enterText(find.byType(TextFormField).at(0), 'demo@ejemplo.pe');
    await tester.enterText(find.byType(TextFormField).at(1), 'contrasena123');
    await tester.enterText(find.byType(TextFormField).at(2), 'contrasena123');
    await tester.tap(find.text('Registrarme'));
    await tester.pumpAndSettle();

    _routerDe(tester).go('/citas');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Agregar cita'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, 'Cardiología');
    await tester.ensureVisible(find.text('Guardar'));
    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle();
    expect(find.text('Cardiología'), findsOneWidget);
    await tester.tap(find.text('Editar'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, 'Oftalmología');
    await tester.ensureVisible(find.text('Guardar'));
    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle();
    expect(find.text('Oftalmología'), findsOneWidget);
    await tester.tap(find.text('Eliminar'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Eliminar'));
    await tester.pumpAndSettle();
    expect(find.text('Oftalmología'), findsNothing);

    _routerDe(tester).go('/medicamentos');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Agregar medicamento'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextFormField).at(0),
      'Medicamento ficticio',
    );
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'Dosis registrada',
    );
    await tester.ensureVisible(find.text('Guardar'));
    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle();
    expect(find.text('Medicamento ficticio'), findsOneWidget);
    await tester.tap(find.text('Editar'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextFormField).at(0),
      'Otro medicamento ficticio',
    );
    await tester.ensureVisible(find.text('Guardar'));
    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle();
    expect(find.text('Otro medicamento ficticio'), findsOneWidget);
    await tester.tap(find.text('Eliminar'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Eliminar'));
    await tester.pumpAndSettle();
    expect(find.text('Otro medicamento ficticio'), findsNothing);
  });

  testWidgets('acceso y formularios no desbordan con texto al 200 %', (
    tester,
  ) async {
    tester.binding.platformDispatcher.textScaleFactorTestValue = 2.0;
    addTearDown(
      tester.binding.platformDispatcher.clearTextScaleFactorTestValue,
    );
    await tester.pumpWidget(const AppSalud());
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Crear una cuenta'));
    await tester.tap(find.text('Crear una cuenta'));
    await tester.pump();
    await tester.enterText(find.byType(TextFormField).at(0), 'demo@ejemplo.pe');
    await tester.enterText(find.byType(TextFormField).at(1), 'contrasena123');
    await tester.enterText(find.byType(TextFormField).at(2), 'contrasena123');
    await tester.ensureVisible(find.text('Registrarme'));
    await tester.tap(find.text('Registrarme'));
    await tester.pumpAndSettle();
    _routerDe(tester).go('/citas');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Agregar cita'));
    await tester.pumpAndSettle();
    expect(find.text('Nueva cita'), findsOneWidget);
    await tester.ensureVisible(find.text('Cancelar'));
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    _routerDe(tester).go('/medicamentos');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Agregar medicamento'));
    await tester.pumpAndSettle();
    expect(find.text('Nuevo medicamento'), findsOneWidget);
  });
}
