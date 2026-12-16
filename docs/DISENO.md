# Diseño técnico · Salud Digital

**Estado:** implementación de preparación del 16/12/2026; 10 pruebas locales verdes. El estudiante confirmó el flujo en Android con Firebase; reglas con dos usuarios pendientes.

## Arquitectura

`AppSalud` selecciona repositorio Firebase si la inicialización funciona y repositorio en memoria si no. `SesionBloc` gobierna el acceso. `AppRouter` conecta `RouterRefresh` al stream de sesión; el `redirect` impide rutas protegidas sin usuario. El `HomeShell` crea `CitasBloc` y `MedicamentosBloc` solo tras iniciar sesión. Los dos BLoC escuchan los streams de repositorio y sus páginas representan estados. El dominio no importa Flutter ni Firebase.

```text
UI → BLoC → contrato de repositorio → Firestore o memoria
                    ↓
             entidades de dominio
```

## Datos

- `usuarios/{uid}/citas/{citaId}`: especialidad, fechaHora, nota opcional, estado, creadoEn, actualizadoEn.
- `usuarios/{uid}/medicamentos/{medicamentoId}`: nombre, dosis, proximaToma, frecuenciaHoras, activo, creadoEn, actualizadoEn.
- `Cita` y `Medicamento` usan `DateTime`; los DTO convierten a `Timestamp`. Al crear se envían las dos marcas con `FieldValue.serverTimestamp()`; al editar solo `actualizadoEn`.
- `ResumenTablero.calcular` filtra citas futuras programadas y medicamentos activos y elige el más próximo de cada conjunto. No se guarda un documento de tablero.

## Rutas y estados

| Ruta | Estado sin sesión | Estado con sesión |
|---|---|---|
| `/` | `/acceso` | `/tablero` |
| `/acceso` | Formulario de acceso | `/tablero` |
| `/tablero`, `/citas`, `/medicamentos`, `/perfil` | `/acceso` | Pantalla respectiva |
| Otra ruta | `PaginaError` | `PaginaError` |

Con `SesionVerificando`, las rutas conocidas esperan en `/`. El logout emite `CerrarSesion`; el router navega al cambiar la sesión. Las pantallas de datos muestran carga, vacío, datos o error. Crear y editar usan un formulario validado; eliminar requiere confirmación.

## Reglas y límites

`firestore.rules` compara `request.auth.uid` con el `uid` de la ruta y valida tipos, longitudes, estados y frecuencia. `creadoEn` no puede cambiar en `update`; cualquier otra ruta se deniega. Falta probarlas con emulador o proyecto del aula. Los repositorios en memoria solo sirven para demostración local y pierden los datos al cerrar la app. La app registra una dosis escrita por la persona; no calcula ni sugiere dosis. No hay datos reales, notificaciones ni IA dentro de la app.

## Revisión crítica pendiente

- Conservar evidencia verificable del flujo en Android y completar la revisión al 200 % en todas las pantallas.
- Probar reglas con dueño, usuario ajeno, documento inválido y cambio de `creadoEn`.
- Confirmar y documentar el proyecto Firebase autorizado y los casos de reglas con dos usuarios.
