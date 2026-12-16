# AGENTS.md — Salud Digital EPL (SIS048 · Unidad III)

> **Contexto único para estudiantes y agentes de IA** (Claude, Gemini, DeepSeek, ChatGPT, Copilot, Cursor, agentes CLI). Léelo antes de escribir código; si falta un dato, pregunta, no lo inventes.
> Ejecución, Firebase, contingencia y errores: `README.md`. Guía, consigna y rúbrica: `02_Guia…`, `01_Consigna…`, `03_Rubrica…` en `Evaluacion_UnidadIII/`.

| Dato | Valor |
|---|---|
| Proyecto | `salud_digital_epl` · «Salud Digital» · Android `pe.edu.uandina.salud_digital_epl` |
| Curso | SIS048 · Unidad III · 2026-II · Grupo B · UAC · docente: Mtro. Ing. Yover Collantes Valer |
| EPL | 17/12/2026, 16:00–17:30 · 90 min · individual · IA declarada · 20 pts / 30 % |
| Estado | Preparación del 16/12/2026: acceso, rutas, CRUD y tablero implementados; `analyze` limpio y 10 tests verdes; estudiante confirmó prueba manual en Android con Firebase; reglas aún sin prueba de dos usuarios |

## 0. Protocolo operativo para agentes

1. **Lee** `AGENTS.md`, `README.md`, `pubspec.yaml` y los archivos que tocarás; usa el `pubspec.lock` y no supongas APIs.
2. **Plan primero**: interpretación, archivos, supuestos/riesgos y verificación; confirma si el cambio es grande.
3. **Alcance**: edita solo lo acordado; no toques `android/`, `firestore.rules`, `pubspec.*` ni otros módulos sin pedido explícito.
4. **Cambios pequeños**: conserva arquitectura y nombres; archivos completos en chat, diff/parche en agentes con repo.
5. **Verifica** con `flutter analyze` y `flutter test` tras cada cambio y reporta la salida real; nunca afirmes éxito sin evidencia.
6. **No inventes** APIs, paquetes, versiones, rutas ni campos; solo datos ficticios; sin secretos, reglas `if true` ni consejo médico.
7. **Cierra** con hecho/no hecho, pruebas, archivos y riesgos; registra el prompt en `REGISTRO_IA.md` y `DECLARACION_IA.md`.

- **Agentes con repo** (Claude Code, Gemini CLI, Codex, Cursor): abrir el proyecto; «lee `AGENTS.md`, trabaja solo en `<archivos>`, ejecuta analyze/test».
- **Chat** (Claude, Gemini, DeepSeek, ChatGPT, Copilot): adjuntar `AGENTS.md` + archivos; pedir plan, archivos completos y verificación. Plantilla: guía (P0–P18).

## 1. Datos del estudiante (completar antes de empezar)

> El estudiante completa esta tabla en B0; la IA no inventa estos datos.

| Campo | Valor |
|---|---|
| Nombre y apellidos | Jose Jose Quispe Davila |
| Código | 023101527i |
| Sección / grupo | SIS048 |
| Herramienta(s) de IA | ChatGPT (Codex, GPT-6); otras por registrar si se usan |
| Registro / declaración | `REGISTRO_IA.md` · `DECLARACION_IA.md` |
| Conversación (enlace/capturas) | `[COMPLETAR: docs/evidencias/…]` |

## 2. Propósito RSU y límites

«Salud Digital» es el MVP del proyecto RSU **«Salud Digital del Adulto Mayor: desarrollo de aplicaciones para el bienestar y la autonomía»** (Programa 3, UAC 2026-II; personas adultas mayores del Cusco, articulación con CIAM). Organiza citas y horarios de medicamentos con una interfaz accesible para la autonomía y el autocuidado.

- **No diagnostica, no prescribe ni modifica dosis**; no sustituye la indicación médica ni los servicios de salud; no es historia clínica ni receta.
- **Solo datos ficticios** en la EPL y pruebas; datos reales exigirían consentimiento, minimización y controles (Ley N.° 29733, Perú).
- IA = apoyo declarado, no autora: el estudiante entiende, verifica y defiende su código. EPL individual de 90 min; no se reutilizan proyectos ajenos.
- Integra semana 1 (auth, rutas, tema; Guía 09) y semana 2 (Firestore, DTO, CRUD con BLoC, tablero; Guía 10); fuera: notificaciones (S7), IA en la app (S8), integración/CI/AAB (S9–S11).

## 3. Alcance (R1–R9) y fuera de alcance

| ID | Requisito (resumen) |
|---|---|
| R1 | Registro/login/logout con correo y contraseña (Firebase Auth), sesión persistente y errores claros; respaldo en contingencia. |
| R2 | GoRouter con `/`, `/acceso`, `/tablero`, `/citas`, `/medicamentos`, `/perfil` y ruta desconocida; `redirect` + `refreshListenable`; sin sesión → `/acceso`; con sesión, `/` y `/acceso` → `/tablero`; logout solo despacha evento. |
| R3 | `usuarios/{uid}/citas/{citaId}` y `usuarios/{uid}/medicamentos/{medicamentoId}` (opcional `tomas`); DTO con `Timestamp`/`FieldValue.serverTimestamp()`; `firestore.rules` con propietario + validación + denegación por defecto; sin secretos. |
| R4 | CRUD de citas en tiempo real (`snapshots()`) con `CitasBloc` (crear, editar, eliminar con confirmación; estados carga/vacío/error/datos; formulario validado: especialidad, fecha/hora, nota opcional, estado). |
| R5 | CRUD de medicamentos con `MedicamentosBloc` (nombre, dosis, próxima toma, frecuencia 8/12/24 h, activo; estados carga/vacío/error/datos). |
| R6 | Tablero: próxima cita programada futura y próximo medicamento activo (por `proximaToma`), lenguaje claro, actualización automática; se calcula, no se guarda (ampliación opcional: tomas/adherencia). |
| R7 | Accesibilidad: 200 % sin desbordes, contraste, 48×48, semántica, lenguaje claro, estados y confirmaciones. |
| R8 | ≥2 pruebas sin Firebase (dominio/DTO/BLoC/router), `flutter analyze` limpio, `flutter test` verde, evidencia en `docs/evidencias/`. |
| R9 | `AGENTS.md`, plan, prompts trazables, revisión crítica, `REGISTRO_IA.md`, `DECLARACION_IA.md`, README/ADR y demo 2–3 min. |

**Prioridad si falta tiempo:** R1 → R2 → R4 → R5 → R6 → R7 → R8 → R3 (se entrega igual) → R9. **Nunca dejes la app sin compilar.**

**Fuera de alcance:** notificaciones locales/`POST_NOTIFICATIONS`; IA en la app/Gemini; integración, CI, AAB, publicación; iOS/web/escritorio/backend; historia clínica, diagnóstico, prescripción o dosis sugeridas; datos reales o secretos; auth con Google/teléfono/biometría (salvo ampliación indicada).

## 4. Stack y versiones

Flutter 3.41.1 · Dart 3.11.0 (`sdk: ^3.11.0`). `flutter_bloc ^9.1.1` (9.1.1), `go_router ^17.5.0`, `firebase_core ^5.1.0`, `firebase_auth ^7.0.1`, `cloud_firestore ^7.1.0`, `fl_chart ^1.3.1` (opcional), `cupertino_icons ^1.0.8`; dev: `flutter_test`, `flutter_lints ^6.0.0`, `bloc_test ^10.0.0`. Android: `pe.edu.uandina.salud_digital_epl`, «Salud Digital», Google Services 4.4.4, Material 3, `es_PE`. Versiones exactas resueltas en `pubspec.lock`.

- `go_router` 18, `cloud_firestore` 7.2 y `firebase_core` 5.2 exigen Dart 3.12: no actualizar con Dart 3.11; si el laboratorio tiene Flutter más nuevo, `flutter pub upgrade` se documenta.
- No agregar paquetes (`equatable`, `intl`, `provider`, `riverpod`, `freezed`, `get_it`…) sin justificar y aprobar; no inventar APIs.

## 5. Estado actual del proyecto

**Implementado en preparación (16/12/2026):** arranque tolerante del kit; `Usuario`, repositorios Firebase/memoria, `SesionBloc`, `LoginPage` y `SplashPage`; router con `redirect` y `refreshListenable`; `ShellRoute`, `HomeShell` y `PerfilPage`; dominio, DTO, repositorios, BLoC y páginas de citas y medicamentos; `ResumenTablero` y `TableroPage`; reglas por propietario y validación; `PLAN`, `DISENO`, ADR, registro, declaración en borrador y 10 pruebas sin Firebase. Las rutas reales ya no usan placeholders. `flutter analyze` y `flutter test` pasaron en este equipo tras la implementación; ver `README.md`.

**Estado de la verificación:** `google-services.json` está disponible solo localmente y Android SDK ya está instalado. El estudiante confirmó pruebas manuales en emulador Android con Firebase de registro, acceso, citas, medicamentos, tablero y cierre de sesión; las capturas están en su PDF de evidencias. Faltan una prueba de reglas con dos usuarios, TalkBack, medición de contraste y revisión completa al 200 % en dispositivo. El modo memoria es temporal y no persiste al reiniciar.

## 6. Modelo de datos y reglas esperadas

```text
usuarios/{uid}                      # propietario; el uid de la ruta es la frontera
├── citas/{citaId}                  # especialidad 1..80, fechaHora Timestamp, nota? string,
│                                   # estado 'programada'|'completada', creadoEn, actualizadoEn
├── medicamentos/{medicamentoId}    # nombre 1..80, dosis 1..40, proximaToma Timestamp,
│                                   # frecuenciaHoras 8|12|24, activo bool, creadoEn, actualizadoEn
└── tomas/{tomaId}                  # OPCIONAL: medicamentoId, fecha Timestamp, tomado bool
```

- Dominio con `DateTime` (sin Flutter/Firebase); `Timestamp`/`FieldValue` solo en `data/*_dto.dart`. Crear: `creadoEn` y `actualizadoEn` con `FieldValue.serverTimestamp()`; actualizar: **no** tocar `creadoEn`, solo `actualizadoEn`; `nota` vacía → `null`. Sin colección global ni `propietarioId` de cliente; el tablero no guarda documento.
- Dominio: `Usuario{id, correo, nombre}`; `Cita{id, especialidad, fechaHora, nota?, estado, creadoEn?}` + `enum EstadoCita{programada, completada}`; `Medicamento{id, nombre, dosis, proximaToma, frecuenciaHoras, activo, creadoEn?}`; `ResumenTablero.calcular({citas, medicamentos, ahora?})`.

**Reglas (`firestore.rules`):** el kit viene en denegación total (`allow read, write: if false;`); el estudiante las reemplaza y prueba (emulador o `@firebase/rules-unit-testing`). Contrato mínimo:

1. Solo el propietario (`request.auth.uid == uid`) lee/escribe `usuarios/{uid}` y subcolecciones.
2. Citas: `especialidad` string 1..80, `fechaHora` timestamp, `estado` en `['programada','completada']`; `creadoEn` inmutable en update.
3. Medicamentos: `nombre` 1..80, `dosis` 1..40, `proximaToma` timestamp, `frecuenciaHoras` int en `[8,12,24]`, `activo` bool; `creadoEn` inmutable.
4. Tomas (si se implementan): propias, `medicamentoId` existente del mismo uid, `fecha` timestamp, `tomado` bool.
5. Denegación por defecto; nunca `allow read, write: if true`.
6. Probar: propietario OK; otro usuario, datos inválidos y `creadoEn` modificado denegados.

## 7. Arquitectura, convenciones y rutas

Feature-first: `lib/features/{auth,citas,medicamentos,tablero,perfil}/{domain,data,presentation}` + `core/`. UI → BLoC → Repositorio → Firestore/memoria; la UI nunca llama a Firestore/Auth; dominio sin Flutter/Firebase; DTO solo en `data/`; repositorios `abstract interface class` + Firestore y fakes; BLoC con `sealed` eventos/estados (sin `equatable`); inyección en `app.dart` según `ResultadoFirebase.inicializado`.

- Estilo: `snake_case`/`PascalCase`/`camelCase`; textos es_PE; lints del proyecto (`avoid_print`, comillas simples, `strict-casts/raw-types`); sin imports muertos.
- Nombres canónicos: sesión — eventos `VerificarSesion`, `IniciarSesion`, `RegistrarUsuario`, `CerrarSesion`, `SesionCambiada`; estados `Sesion{Verificando,Iniciando,Registrando,SinUsuario,ConUsuario,Error}`. Citas — `CargarCitas`, `CrearCita`, `ActualizarCita`, `EliminarCita`, `CitasCambiaron`; estados `Citas{Inicial,Cargando,Cargadas,Error}`. Medicamentos — `CargarMedicamentos`, `CrearMedicamento`, `ActualizarMedicamento`, `EliminarMedicamento`, `MedicamentosCambiaron`; estados `Medicamentos{Inicial,Cargando,Cargados,Error}`.
- Auth: `AuthFirebaseRepository` traduce `FirebaseAuthException.code` a mensajes en español (no `message` nativo); `RouterRefresh` escucha `SesionBloc.stream` y se pasa como `refreshListenable`; logout: `PerfilPage` despacha `CerrarSesion`, **no** `context.go`.
- `redirect`: `SesionVerificando` → solo `/`; sin sesión (`SesionSinUsuario`/`SesionError`) → solo `/acceso`; con sesión → `/` y `/acceso` a `/tablero`; evitar bucles.

| Ruta | Pantalla | Acceso y comportamiento |
|---|---|---|
| `/` | `SplashPage` | Transitoria: `SesionVerificando` se queda; sin sesión → `/acceso`; con sesión → `/tablero`. |
| `/acceso` | `LoginPage` | Sin sesión; con sesión → `/tablero`. Login/registro, errores y carga. |
| `/tablero` · `/citas` · `/medicamentos` · `/perfil` | `TableroPage` · `CitasPage` · `MedicamentosPage` · `PerfilPage` | Protegidas; sin sesión → `/acceso`; `/perfil` despacha `CerrarSesion`. |
| desconocida | `PaginaError` | Pública; ubicación y «Volver al inicio» (`/`). |

- `ShellRoute` + `NavigationBar` para las 4 secciones protegidas; crear BLoC de datos dentro del shell (no consultar Firestore sin sesión). En el kit **todo es placeholder**.

## 8. Accesibilidad y UX (R7)

- Táctil ≥48×48 (botones ya en 48); texto al **200 %** sin overflow (`SingleChildScrollView`, `Expanded`/`Flexible`, `Wrap`; probar con `textScaler: TextScaler.linear(2.0)`).
- Contraste AA (≥4.5:1); `ColorScheme` del tema (4 variantes). Semántica (`Semantics`/`tooltip`/`semanticsLabel`), errores con `liveRegion: true`, gráficas fuera de semántica + resumen textual.
- Lenguaje claro es_PE; errores que digan qué hacer; estados carga/vacío/error/datos; confirmar al eliminar; etiquetas visibles, teclados y `autofillHints`; nada solo por color.

## 9. Reglas de IA y datos

- Herramientas: Claude, Gemini, DeepSeek, ChatGPT, Copilot, Cursor y agentes CLI; verifica disponibilidad/plan/región (no se exige pagar).
- Declara en `DECLARACION_IA.md` y registra en `REGISTRO_IA.md` (prompt, objetivo, salida, verificación, decisión); enlace/capturas en `docs/evidencias/`. No inventes evidencia; verifica cada salida (leer, analyze/test, probar) y pide segunda opinión.
- **Datos ficticios** («Cardiología», «Losartán 50 mg», `demo@ejemplo.pe`); nunca datos reales de salud, pacientes, familiares ni compañeros.
- **Sin secretos** (no `google-services.json` en repo/chats/capturas, API keys, contraseñas ni keystores); minimiza datos: solo correo y contraseña.
- Reglas cerradas (propietario + validación + deny); nunca `if true`. Ley N.° 29733; sin diagnósticos, prescripciones ni dosis sugeridas.

## 10. Comandos y verificación

```bash
flutter pub get
flutter analyze                 # esperado: No issues found!
flutter test                    # último resultado documentado: 10 pruebas verdes
./tool/verificar.sh             # pub get + analyze + test
flutter run -d <id>             # requiere emulador/dispositivo Android
firebase deploy --only firestore:rules,firestore:indexes
firebase emulators:start --only auth,firestore
```

- Kit verificado el 15/12/2026 (Flutter 3.41.1 / Dart 3.11.0) con `analyze` + `test` sin `google-services.json`; evidencia en `VERIFICACION.md`.
- La salida histórica de `flutter doctor` en `docs/evidencias/` precede a la instalación posterior del Android SDK. El estudiante confirmó el flujo Android/Firebase; APK y reglas con dos usuarios no están documentados como verificados.
- Sin Firebase: repositorios en memoria/fakes; no inicialices Firebase en tests. Google Services se aplica solo si existe `android/app/google-services.json`.
- Las reglas actuales validan propietario y campos; falta probarlas con dos usuarios. `android/local.properties` es local y no se versiona.

## 11. Definición de terminado (DoD)

- [ ] App compila y arranca en el emulador/dispositivo del laboratorio.
- [ ] R1–R2: auth completa; rutas y redirect sin bucles; logout por evento; ruta desconocida → `PaginaError`.
- [ ] R3: reglas de propietario + validación + deny probadas; sin secretos.
- [ ] R4–R5: CRUD en tiempo real con BLoC, estados completos, validación y borrado confirmado.
- [ ] R6–R7: tablero calculado; 48×48, 200 % sin overflow, contraste, semántica y lenguaje claro.
- [ ] R8: analyze limpio, test verde con ≥2 pruebas sin Firebase, evidencias.
- [ ] R9: plan, diseño, ADR, README, registro/declaración IA, demo 2–3 min; `AGENTS.md` actualizado.
- [ ] Sin placeholders, datos reales, secretos ni generados (`build/`, `.dart_tool/`, `local.properties`, `google-services.json`, `.idea/`); entrega según consigna; el estudiante explica el código.

---

*Preparación EPL · Unidad III · SIS048 · UAC. Actualizar estado final y decisiones durante la evaluación; el detalle de ejecución está en `README.md`.*
