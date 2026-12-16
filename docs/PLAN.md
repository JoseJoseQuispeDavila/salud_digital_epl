# Plan de trabajo · Salud Digital EPL

**Estudiante:** Jose Jose Quispe Davila · **Código:** 023101527i · **Grupo:** SIS048  
**Preparación:** 16/12/2026 · **EPL:** 17/12/2026, 16:00–17:30 (America/Lima)

## Objetivo y estado de partida

Construir sobre el kit una app Android que permita acceso, citas, medicamentos y un tablero accesible. El kit original contenía rutas provisionales y tres pruebas de arranque. La carpeta de plantillas se revisó el 16/12/2026. Ya se instalaron Flutter 3.41.1, Dart 3.11.0 y posteriormente Android SDK; se implementaron funciones R1–R6 en preparación. `flutter analyze` está limpio y `flutter test` pasa 10 pruebas. `google-services.json` está disponible solo localmente. El estudiante confirmó pruebas manuales del flujo Android con Firebase; faltan pruebas de reglas con dos usuarios.

## Alcance y prioridad

| Orden | Requisito | Incremento y evidencia |
|---|---|---|
| 1 | R1 | Registro, login, logout y sesión mediante repositorio y `SesionBloc`; prueba del flujo. |
| 2 | R2 | `redirect`, `refreshListenable`, rutas protegidas y shell; prueba sin bucles. |
| 3 | R4 | CRUD de citas, stream, estados y confirmación; prueba de BLoC. |
| 4 | R5 | CRUD de medicamentos, stream y estados; prueba de BLoC. |
| 5 | R6 | Próxima cita programada futura y medicamento activo calculados; prueba de dominio. |
| 6 | R7 | Texto al 200 %, controles de 48×48, semántica y lenguaje claro; inspección manual. |
| 7 | R8 | Dos o más pruebas nuevas sin Firebase, `flutter analyze`, `flutter test` y salidas guardadas. |
| 8 | R3 | DTO, subcolecciones por uid y reglas cerradas; probar propietario, otro usuario, datos inválidos y `creadoEn`. |
| 9 | R9 | Registro, declaración, README, ADR, evidencias y demo. |

Fuera del alcance: notificaciones, IA dentro de la app, tomas/adherencia, iOS, backend propio, diagnóstico, prescripción y datos reales.

## Cronograma de la EPL

| Minutos | Hora | Bloque | Prompts | Control |
|---|---|---|---|---|
| 0–5 | 16:00–16:05 | Entorno y briefing | — | Confirmar Flutter, Android y Firebase. |
| 5–15 | 16:05–16:15 | B0: contexto y plan | P0–P1 | CP1: `AGENTS.md` y este plan. |
| 15–25 | 16:15–16:25 | B1: diseño | P2–P3 | CP2: `DISENO.md` y borrador de reglas. |
| 25–38 | 16:25–16:38 | B2: acceso | P4–P6 | CP3: sesión y `analyze`. |
| 38–48 | 16:38–16:48 | B3: rutas | P7 | CP4: navegación protegida. |
| 48–62 | 16:48–17:02 | B4: citas | P8–P9 | CP5: CRUD demostrable. |
| 62–78 | 17:02–17:18 | B5: medicamentos y tablero | P10–P12 | CP6: datos y resumen. |
| 78–86 | 17:18–17:26 | B6: pruebas y reglas | P13–P16 | CP7: `analyze`/`test` y revisión. |
| 86–90 | 17:26–17:30 | B7: cierre | P17–P18 | CP8: ZIP, PDF y demo. |

## Riesgos y respuesta

| Riesgo | Señal | Acción |
|---|---|---|
| Falta Firebase | No hay JSON o falla conexión | Repositorios en memoria con datos ficticios; documentar que no se probó persistencia real. |
| Falta Android | `flutter devices` no muestra destino | Verificar código con `analyze`/`test`; probar en laboratorio antes de entregar. |
| SDK o dependencias distintos | `pub get` falla | Usar `pubspec.lock`; no actualizar paquetes sin comprobar compatibilidad. |
| IA inventa API | Error de análisis | Revisar versión y firma; corregir incremento acotado; registrar el error. |
| Router entra en bucle | Pantalla blanca o redirección repetida | Verificar por separado sesión verificando, sin sesión y con sesión. |
| Reglas deniegan o exponen datos | `permission-denied` o lectura ajena | Probar propietario, extraño y datos inválidos; nunca abrir con `if true`. |
| Texto al 200 % desborda | Overflow en pantalla | Usar scroll y diseño flexible; probar en dispositivo. |
| Se agota el tiempo | Checkpoint incumplido | Conservar último estado compilable, recortar extras y anotar limitaciones. |

## Verificación y entrega

Después de cada incremento: leer el diff, ejecutar `flutter analyze` y `flutter test`, probar manualmente cuando haya Android y registrar resultados reales en `docs/evidencias/` y `REGISTRO_IA.md`. Entregar el proyecto sin `.dart_tool/`, `build/`, `google-services.json`, contraseñas ni datos reales; añadir PDF de evidencias de 2–4 páginas y demo de 2–3 minutos. Los resultados que aún no se ejecutaron quedan pendientes, no se declaran como aprobados.

## Decisiones abiertas

- Confirmar si el docente entrega `google-services.json` y proyecto Firebase del aula.
- Confirmar disponibilidad de emulador o celular Android en el laboratorio.
- El estudiante añadirá enlace o capturas de esta conversación y firmará la declaración cuando corresponda.
