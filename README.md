# Salud Digital · EPL Unidad III (SIS048)

Aplicación Flutter Android para organizar citas y horarios de medicamentos con una interfaz clara para personas adultas mayores. **Solo organiza registros:** no diagnostica, prescribe, modifica dosis ni reemplaza una indicación profesional. Usa únicamente datos ficticios de prueba.

**Estudiante:** Jose Jose Quispe Davila · **Código:** 023101527i · **Grupo:** SIS048.  
**Estado:** implementación de preparación del 16/12/2026. `flutter analyze` y `flutter test` se ejecutaron localmente; Android y Firebase real siguen pendientes de comprobar en laboratorio.

## Funciones

- Registro, inicio y cierre de sesión con correo y contraseña. Con Firebase configurado usa Firebase Auth; sin él usa un repositorio local temporal.
- Rutas protegidas `/tablero`, `/citas`, `/medicamentos` y `/perfil` mediante GoRouter, `redirect` y `refreshListenable`.
- Crear, listar, editar y eliminar citas y medicamentos, con actualización por stream y confirmación antes de borrar.
- Tablero calculado con la próxima cita futura programada y el medicamento activo con la próxima toma más cercana.
- Estados de carga, vacío y error; formularios validados y textos en español.

## Ejecutar

Usa Flutter 3.41.1, Dart 3.11.0 y las versiones resueltas en `pubspec.lock`:

```powershell
flutter pub get
flutter analyze
flutter test
flutter devices
flutter run -d <id-del-dispositivo>
```

Para Firebase del aula, coloca **localmente** el `google-services.json` entregado por el docente en `android/app/` y verifica que su `package_name` sea `pe.edu.uandina.salud_digital_epl`. El archivo está excluido del repositorio; no lo pegues en chats ni lo incluyas en el ZIP. El proyecto Firebase debe tener Authentication con correo/contraseña y Cloud Firestore habilitados. `firestore.rules` debe desplegarse en el proyecto autorizado antes de usar Firestore:

```powershell
firebase deploy --only firestore:rules,firestore:indexes
```

Sin Firebase, la app indica **modo de demostración local**. Registra una cuenta ficticia para acceder; cuenta, citas y medicamentos se pierden al cerrar la app. No es una prueba de persistencia real.

## Arquitectura y datos

`lib/features/` separa dominio, datos y presentación. Las pantallas envían eventos a `SesionBloc`, `CitasBloc` y `MedicamentosBloc`; estos usan contratos de repositorio con implementaciones Firestore o memoria. `Timestamp` y `FieldValue.serverTimestamp()` se manejan en los DTO de datos. El dominio usa `DateTime` y calcula el tablero sin guardarlo en Firestore. La decisión está explicada en [ADR 0001](docs/adr/0001-arquitectura-y-datos.md) y el mapa en [DISENO.md](docs/DISENO.md).

Firestore usa `usuarios/{uid}/citas/{citaId}` y `usuarios/{uid}/medicamentos/{medicamentoId}`. Las reglas comparan el uid de la ruta con el usuario autenticado, validan campos y deniegan el resto. **Prueba de reglas pendiente:** dueño permitido; usuario ajeno, documento inválido y cambio de `creadoEn` denegados.

## Verificación y limitaciones

En este equipo se ejecutaron `flutter pub get`, `flutter analyze` y `flutter test`. Hay 10 pruebas sin Firebase: BLoC de citas, DTO, cálculo de tablero, rutas/acceso, flujo local del CRUD completo y una comprobación de acceso y formularios de citas y medicamentos al 200 % de texto. Esa prueba detectó un desborde del selector de frecuencia; se corrigió y volvió a pasar. Las salidas finales se guardan en `docs/evidencias/`. `flutter doctor -v` indica que falta Android SDK; tampoco hay `google-services.json` ni emulador/dispositivo. Por ello no se ha ejecutado la app en Android ni probado Firebase Auth o Firestore real. Tampoco se ha comprobado TalkBack, contraste medido ni todas las pantallas al 200 % en un dispositivo. Estas comprobaciones deben hacerse en el laboratorio y documentarse antes de entregar.

Fuera de alcance: notificaciones, IA dentro de la app, tomas/adherencia, iOS, backend propio y recomendaciones médicas.

## IA y entrega

Se usó ChatGPT (Codex, GPT-6) durante la preparación del 16/12/2026 para analizar los documentos y desarrollar esta versión. El trabajo y las correcciones observadas constan en [REGISTRO_IA.md](REGISTRO_IA.md); [DECLARACION_IA.md](DECLARACION_IA.md) es un borrador que el estudiante debe revisar y firmar tras la EPL. El plan está en [PLAN.md](docs/PLAN.md). `CHECKLIST_ENTREGA.md` y `GUION_DEMO.md` sirven para el cierre y ensayo. La entrega final requiere el ZIP o repositorio, un PDF de evidencias de 2–4 páginas y una demo de 2–3 minutos; excluye `.dart_tool/`, `build/`, `google-services.json`, credenciales y datos reales.
