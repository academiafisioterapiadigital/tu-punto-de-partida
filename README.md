# Tu punto de partida · Formulario de entrada AFD

Formulario de entrada de los alumnos del Método Fisioterapeuta Digital (Academia de Fisioterapia Digital). Es la foto del momento en que el alumno entra al programa: sirve al equipo para conocer su punto de partida y a Claude como primera fuente del pack de contexto de su Proyecto.

- **Publicada en:** https://academiafisioterapiadigital.github.io/tu-punto-de-partida/
- **Vista previa sin guardar nada:** añade `?demo` al final del enlace.
- **Datos:** Supabase (proyecto Academia Fisioterapia Digital), tabla `ejercicio_punto_partida`. Una fila por alumno y foto (`entrada` / `salida`). Las respuestas abiertas van en `respuestas`; los 7 números y las 3 escalas de la sección 1 van en columnas propias, para comparar entrada y salida en los casos de éxito. El consentimiento va en `consentimiento` (`nombre`, `anonimo`, `no`).
- **Acceso:** el alumno escribe su correo (tiene que estar en `alumnos`) y recibe un enlace de acceso (Supabase Auth). Su fila se crea sola al entrar por primera vez. Solo puede leer y guardar su propia fila, y deja de poder editarla al enviarla: lo comprueba la base de datos (RLS), no la página.
- **Este repositorio solo contiene la página y las preguntas, que son genéricas.** Ninguna respuesta se guarda aquí.

## Dar de alta a un alumno
1. Añadir su correo en `alumnos`.
2. Enviarle el enlace de la página.

## Funciones
- Guardado automático mientras escribe.
- Dictado por voz en las respuestas largas (reconocimiento de voz del navegador: Chrome, Edge y Safari).
- Al terminar: consentimiento para casos de éxito, envío y descarga de `formulario-entrada.md` para subirlo a su Proyecto de Claude.
