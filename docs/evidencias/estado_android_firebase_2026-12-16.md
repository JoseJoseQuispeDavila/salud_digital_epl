# Estado de evidencia de Android y Firebase · 16/12/2026

- Comprobación local de configuración: Android SDK instalado; `flutter emulators` mostró el AVD `Medium_Phone_API_37.0`; existe `android/app/google-services.json` en este equipo (contenido no copiado ni publicado).
- El estudiante afirmó que hizo la demo en Android con Firebase y probó registro, acceso, citas, medicamentos, tablero y cierre de sesión. El PDF de evidencias contiene capturas de la interfaz.
- El AVD configurado no identifica necesariamente el emulador utilizado en esa demo. La presencia del JSON y las capturas tampoco demuestran que Auth y Firestore hayan procesado las operaciones. Esta revisión no ejecutó la aplicación por indicación del estudiante.
- Para cerrar la evidencia, incorporar una captura con el nombre del emulador durante la ejecución y capturas de Firebase Console que muestren un usuario de prueba en Authentication y documentos ficticios creados en `usuarios/{uid}/citas` y `usuarios/{uid}/medicamentos`, con datos sensibles ocultos. Otra opción es un registro de ejecución que identifique dispositivo y proyecto Firebase, acompañado de una prueba de persistencia tras reiniciar la app. No incluir claves, contraseñas ni el JSON.

La salida anterior de `flutter_doctor_2026-12-16.txt` refleja el estado previo a instalar Android SDK; se conserva como evidencia histórica.
