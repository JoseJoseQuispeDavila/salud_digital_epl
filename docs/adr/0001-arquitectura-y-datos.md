# ADR 0001 · BLoC con repositorios intercambiables

**Fecha:** 16/12/2026 · **Estado:** aplicado en preparación; el estudiante confirmó el flujo Android/Firebase, con reglas aún pendientes de prueba.

## Contexto

La EPL requiere listas en tiempo real, pruebas sin Firebase y un modo de contingencia cuando falta la configuración del aula.

## Decisión

Las páginas envían eventos a `SesionBloc`, `CitasBloc` y `MedicamentosBloc`. Los BLoC reciben contratos de repositorio. Hay implementaciones Firestore y en memoria con el mismo contrato. El router escucha los cambios de sesión. El tablero calcula su resumen a partir de las listas emitidas por los BLoC.

## Consecuencias

Se pueden probar el cálculo y el flujo local sin Firebase. El código de Firebase queda en la capa de datos. El modo en memoria no persiste entre ejecuciones. El estudiante confirmó el flujo manual en Android con Firebase; falta una prueba documentada de persistencia y reglas con dos usuarios. La UI muestra errores y permite reintentar la carga.
