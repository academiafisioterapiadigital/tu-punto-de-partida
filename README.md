# Tu punto de partida · Formulario de entrada AFD

Formulario de entrada de los alumnos del Método Fisioterapeuta Digital (Academia de Fisioterapia Digital). Es la foto del momento en que el alumno entra al programa: sirve al equipo para conocer su punto de partida y a Claude como primera fuente del pack de contexto de su Proyecto.

- **Publicada en:** https://academiafisioterapiadigital.github.io/tu-punto-de-partida/
- **Vista previa sin guardar nada:** añade `?demo` al final del enlace.
- **Datos:** Supabase (proyecto Academia Fisioterapia Digital), tabla `ejercicio_punto_partida`. Una fila por alumno y foto (`entrada` / `salida`). Las respuestas abiertas van en `respuestas`; los 7 números y las 3 escalas de la sección 1 van en columnas propias, para comparar entrada y salida en los casos de éxito. El consentimiento va en `consentimiento` (`nombre`, `anonimo`, `no`).
- **Acceso:** como los ejercicios de la academia: el alumno escribe su correo y entra si está activo en `alumnos` y tiene la formación MFD (hoy "Método Especialista Digital") en `alumno_formaciones`. Sin emails de acceso. La página no toca la tabla directamente: todo pasa por las funciones `punto_partida_abrir` y `punto_partida_guardar`, que solo leen y escriben la fila de ese alumno y la bloquean al enviarla. La fila se crea sola la primera vez.
- **Este repositorio solo contiene la página y las preguntas, que son genéricas.** Ninguna respuesta se guarda aquí.

## Dos caminos en un solo formulario
La primera pregunta («¿Ya tienes pacientes online?») se guarda en `camino` (`online_regular`, `online_sueltos`, `empiezo`) y adapta el texto de unas 15 preguntas. Los números online se piden a todos (quien empieza pone 0: es su foto de entrada). Quien empieza responde además tres datos de su consulta (`consulta_pacientes_mes`, `consulta_precio_sesion`, `consulta_horas_semana`).

## Dar de alta a un alumno
1. Añadir su correo en `alumnos` y asignarle la formación MFD en `alumno_formaciones`.
2. Enviarle el enlace de la página.

## Funciones
- Guardado automático mientras escribe.
- Dictado por voz en las respuestas largas (reconocimiento de voz del navegador: Chrome, Edge y Safari).
- Al terminar: consentimiento para casos de éxito, envío y descarga de `formulario-entrada.md` para subirlo a su Proyecto de Claude.
