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

---

# Tu semana · Formulario de seguimiento semanal (`/semana/`)

- **Publicada en:** https://academiafisioterapiadigital.github.io/tu-punto-de-partida/semana/ (vista previa sin guardar: añade `?demo`).
- **Datos:** Supabase, tablas `seguimiento_alumnos` (ficha: programa, fechas, etapas, testimonio) y `seguimiento_semanal` (una fila por alumno y semana; respuestas en `respuestas`).
- **Acceso:** el alumno escribe su correo y entra si está activo en `alumnos` y tiene ficha activa en `seguimiento_alumnos`. Todo pasa por `semana_abrir` y `semana_guardar`.
- **Semana:** la decide la base de datos. El formulario de una semana se abre el jueves y se puede rellenar hasta el miércoles siguiente (hora de Canarias). Se puede corregir después de enviarlo mientras esa semana siga abierta.
- **Partes:** cuatro bloques generales iguales para todos (la roca, los números, cómo te has sentido, la roca de la próxima semana) y «Tu foco del mes», que depende de las etapas del alumno (`etapas` en su ficha; puede tener varias a la vez). Etapas: `crear_servicio`, `revisar_servicio`, `red_cercana`, `arrancar_contenido` (con contador de 30 contenidos), `optimizar_contenido`, `lead_magnet`, `ventas`.

## Dar de alta a un alumno en el seguimiento
Insertar su fila en `seguimiento_alumnos` con sus etapas y enviarle el enlace.

---

# Tu estrategia · Diagnóstico de estrategia de contenido (`/estrategia/`)

- **Publicada en:** https://academiafisioterapiadigital.github.io/tu-punto-de-partida/estrategia/ (vista previa sin guardar en la base de datos: añade `?demo`).
- **Para qué:** herramienta de las clases extra de estrategia de contenido (bloque Rompe la Cuarta Pared). El alumno responde sobre su cuenta, pega los datos de sus últimos 10 reels (con una instrucción que copia en Claude con vidIQ o el navegador) y recibe su foco, su reparto 6-2-1-1, su ruta de 10 reels, su calendario, lo que ya le funciona, ajustes y el menú de formatos por función con ejemplos.
- **Datos:** Supabase, tabla `ejercicio_tu_estrategia`. Una fila por cada vez que el alumno hace el test (historial: puede ver informes anteriores). `datos` = respuestas y sus 10 reels; `resultado` = foco y cifras calculadas.
- **Acceso:** el alumno escribe su correo y entra si está activo en `alumnos`. Todo pasa por `estrategia_abrir`, `estrategia_borrador` y `estrategia_guardar`.
- **Autoguardado:** mientras rellena el test, el avance se guarda solo en `ejercicio_tu_estrategia_borrador` (uno por alumno). Si sale a mitad, al volver continúa donde lo dejó. Al terminar, el borrador pasa a ser un informe y se borra. Si ya hizo el test, entra directamente a sus formatos; puede repetir el test cuando quiera.
- **Formatos:** el menú y sus enlaces viven en el propio `index.html` (objeto `FM`). La lista de trabajo está en afd-brain: `20-formacion/modulos/rompe-la-cuarta-pared/clases-extra-estrategia/ejemplos-de-formatos.md`.
- **Descarga:** al final, el alumno descarga su informe en `.md` para dárselo a su Claude.

---

# Tus historias · Test y plan de historias (`/historias/`)

- **Publicada en:** https://academiafisioterapiadigital.github.io/tu-punto-de-partida/historias/ (vista previa sin guardar: añade `?demo`).
- **Datos:** Supabase, tabla `ejercicio_tus_historias` (una fila por test: `datos` con lo que rellena el alumno y `resultado` con su escenario, dosis y números). Cada vez que repite el test se guarda una fila nueva, y la herramienta compara sus números con el test anterior.
- **Acceso:** igual que «Tu estrategia»: el alumno escribe su correo y entra si está activo en `alumnos`. Todo pasa por `historias_abrir` y `historias_guardar`. Si ya hizo «Tu estrategia», se rellenan solos su cuenta, sus seguidores y el foco de sus reels.
- **Al terminar:** descarga de su plan (`mi-plan-de-historias.md`) y del prompt semanal (`prompt-mi-semana-de-historias.md`), ya rellenado con sus resultados, para usarlo en su Proyecto de Claude.
- **Prompt semanal:** la plantilla está en `historias/prompt-plan-semanal.md` y va copiada dentro de `historias/index.html`; si se cambia una, hay que cambiar la otra.
