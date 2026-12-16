# Registro de uso de IA · EPL Unidad III

**Estudiante:** `Jose Jose Quispe Davila`  
**Fecha:** `16/12/2026 (preparación; registrar por separado lo realizado en la EPL)`  
**Herramienta principal:** `ChatGPT (Codex, GPT-6)`  
**Herramienta de revisión (segunda opinión):** ninguna usada hasta ahora  
**Enlace a la conversación principal (público o de solo lectura):** `[ ]`  
**Enlace a la conversación de revisión:** `[ ]`

> Si la herramienta no permite compartir la conversación, guarda capturas con
> fecha/hora en `docs/evidencias/ia/` y pega aquí los prompts completos y un
> resumen de la respuesta. **No incluyas credenciales ni datos personales.**

## 1. Bitácora de prompts

| # | Hora | Bloque / prompt | Herramienta y modelo | Qué pedí (resumen) | Qué obtuve (archivos o resultado) | Cómo lo verifiqué | Decisión |
|---|---|---|---|---|---|---|---|
| 1 | 16/12, hora no registrada | Preparación · análisis | ChatGPT (Codex, GPT-6) | Analizar consigna, guía, rúbrica y ZIP; distinguir requisitos y plantillas | Resumen de entregables, puntajes y prioridades | Lectura de los tres PDF y seis archivos del ZIP | Aceptado como orientación previa |
| 2 | 16/12, hora no registrada | Preparación · desarrollo | ChatGPT (Codex, GPT-6) | Revisar Drive, completar plantillas respetando formato y desarrollar el kit | `docs/PLAN.md`, `docs/DISENO.md`, ADR, código de auth, router, citas, medicamentos y tablero | Lectura de Drive y proyecto; `flutter analyze` y `flutter test` durante la implementación | Aceptado con correcciones; validar en Android y Firebase |
| 3 | 16/12, hora no registrada | Preparación · verificación | ChatGPT (Codex, GPT-6) | Corregir observaciones y verificar flujo local | Ajustes de estilo y prueba de acceso, CRUD y texto al 200 % | `flutter test`: 10 pruebas aprobadas; `flutter analyze`: última ejecución limpia antes de esta actualización documental | Aceptado; conservar salidas finales |
| 4 | 16/12, hora no registrada | Preparación · entrega | ChatGPT (Codex, GPT-6) | Pregunté qué tenía que enviar y qué hacer primero | Revisión de README, checklist, guion y evidencias; lista de entrega y pasos | Contrasté la respuesta con los archivos del proyecto | Usé la lista como guía; confirmar formato final en el campus |
| 5 | 16/12, hora no registrada | Preparación · evidencias | ChatGPT (Codex, GPT-6) | Pregunté qué hacer después con las capturas | Sugerencia de preparar un Word y exportarlo a PDF; orden para completar documentos y ZIP | Revisé que en `docs/evidencias/` solo estaban las salidas de Flutter | Prepararé personalmente el Word y el PDF con capturas reales |
| 6 | 16/12, 15:05 | Preparación · documentación | ChatGPT (Codex, GPT-6) | Pedí redactar el registro y la declaración de IA en un lenguaje natural | Edición de `REGISTRO_IA.md` y `DECLARACION_IA.md` | Revisar personalmente nombres, afirmaciones, fechas, pruebas y firma antes de entregar | Borrador sujeto a mi revisión |
| 7 | 16/12, hora no registrada | Preparación · cierre de documentación | ChatGPT (Codex, GPT-6) | Pedí completar las partes personales del registro y la declaración | Redacción de respuestas de sustentación y registro de las pruebas que confirmé haber hecho en Android con Firebase | Confirmé en la conversación las funciones probadas y que no usé otra IA | Revisar el texto final y firmar personalmente |
| 8 | 16/12, hora no registrada | Preparación · revisión de evidencia | ChatGPT (Codex, GPT-6) | Contrastar la afirmación del PDF sobre Android y Firebase con el README y corregir inconsistencias sin ejecutar la app | README y documentos de estado actualizados; nota de evidencia y límites | Lectura de archivos, comprobación de SDK, AVD y presencia local del JSON; sin repetir la prueba manual de Firebase | Aceptado con reserva: falta evidencia directa de Firebase y del emulador usado |
| 9 |  |  |  |  |  |  |  |
| 10 |  |  |  |  |  |  |  |
| 11 |  |  |  |  |  |  |  |
| 12 |  |  |  |  |  |  |  |

**Cómo llenar la bitácora**

- **Bloque / prompt:** por ejemplo, `B4 · P8` (ver el índice de la guía).
- **Qué pedí:** una línea; si el prompt es largo, indica el ID y el archivo donde
  lo guardaste (`docs/prompts/P8.md`).
- **Qué obtuve:** archivos creados/modificados o resultado concreto.
- **Cómo lo verifiqué:** comando (`flutter analyze`, `flutter test`), prueba
  manual, revisión de código, contraste con documentación oficial o con una
  segunda IA.
- **Decisión:** `aceptado`, `aceptado con ajustes`, `rechazado`, `rehecho`.
- Registra también los prompts que **no** funcionaron: son evidencia de
  iteración y aprendizaje.

## 2. Errores de la IA y cómo los detecté

| # | Error o propuesta de la IA | Cómo lo detecté | Corrección aplicada | Evidencia |
|---|---|---|---|---|
| 1 | Faltaban llaves en dos condiciones de `home_shell.dart` | `flutter analyze` señaló `curly_braces_in_flow_control_structures` | Se añadieron llaves | Salida de `flutter analyze` de preparación |
| 2 | El test al 200 % intentó pulsar un botón fuera de la vista | `flutter test` falló al tocar «Crear una cuenta» | Se desplazó hasta el botón con `ensureVisible` | `test/widget_test.dart` y nueva ejecución verde |
| 3 | El selector de frecuencia del medicamento desbordaba al 200 % | `flutter test` mostró `RenderFlex overflowed by 110 pixels` | Se añadió `isExpanded: true` al selector de frecuencia y al de estado de cita | `test/widget_test.dart`; 10 pruebas verdes tras la corrección |
| 4 | Faltaba documentar las pruebas manuales de Android | Lo advertí al revisar `docs/evidencias/` | Confirmé que probé con Firebase registro, acceso, citas, medicamentos, tablero y cierre de sesión; faltan capturas en el proyecto | Esta conversación; PDF de evidencias por preparar |

## 3. Verificación cruzada (segunda opinión)

| Aspecto revisado | IA revisora | Hallazgo | Acción | Evidencia |
|---|---|---|---|---|
| Arquitectura, reglas y accesibilidad | No se usó otra IA hasta ahora | Sin segunda opinión registrada | Añadirla solo si realmente se realiza | — |

## 4. Resumen para la sustentación

- **Decisión técnica más importante:** usar repositorios intercambiables para Firebase y el modo local de demostración; debo poder explicar cómo se elige cada uno.
- **Prompt que más me ayudó y por qué (borrador para revisar):** el de verificación del flujo local y del texto al 200 %, porque permitió detectar un desborde concreto y corregirlo antes de preparar la entrega.
- **Error detectado durante el trabajo con IA:** el selector de frecuencia desbordó al probar texto al 200 %. Se ajustó y la prueba volvió a pasar.
- **Qué haría distinto con más tiempo (borrador para revisar):** probaría las reglas de Firestore con dos usuarios y haría una revisión completa de accesibilidad en un dispositivo Android.

> Este registro se entrega con el proyecto y se usa en la evaluación del criterio
> **C6 (proceso con IA)** y **C7 (documentación y sustentación)**. No es un
> trámite: es la evidencia de que dirigiste el desarrollo.
