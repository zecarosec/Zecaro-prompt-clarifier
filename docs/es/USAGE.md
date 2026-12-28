# Uso

## Cómo invocarla

Di lo que quieres en el idioma en el que vas a escribir el prompt:

- "check my prompt", "clarify this prompt", "turn this into an agent task";
- «уточни», «уточни задачу», «подумай как», «проверь мой промпт», «уточни промпт»;
- o escribe `/prompt-clarifier` y pega el borrador.

No la invoques cuando el prompt ya está completo y solo quieres que la tarea se haga, ni cuando necesitas una respuesta en lugar de un prompt.

## Qué ocurre

1. **Revisión.** El borrador se revisa frente a 4 criterios: ausencia de ambigüedad, completitud, datos de entrada, resultado esperado. No se pregunta por lo que ya está indicado o se puede derivar de los archivos.
2. **Preguntas.** Solo las lagunas reales se convierten en preguntas. Una tarjeta `clarify` lleva de 1 a 5 preguntas, hasta 10 por ejecución. Cada pregunta muestra el grupo, la frase de la pregunta, "Why I ask" (por qué lo pregunto) e "If otherwise" (si es de otra manera), y hasta 4 opciones con la recomendada en primer lugar. "Other" (otro) ya está incluido: escribe ahí tu propia respuesta.
3. **Tu respuesta o el valor por defecto.** Una pregunta omitida toma la opción recomendada y se anota en la lista "Taken by default" (tomadas por defecto). Una tarjeta cerrada (`cancelled`) detiene la ejecución. Una tarjeta que expira por tiempo conserva las respuestas que fijaste y aplica los valores por defecto al resto.
4. **Ensamblaje.** Obtienes el prompt refinado, la lista "Assumptions" (supuestos), la lista "Values" (valores) y "Taken by default".
5. **Confirmación.** Una tarjeta pregunta "Run it?" con "Yes, run it" en primer lugar. Solo un "Yes, run it" explícito inicia la tarea: la confirmación nunca se toma por defecto.
6. **Resultado.** La tarea se ejecuta y el resultado se guarda en `artifacts/<YYYY-MM-DD>-<topic>/`; después pasa a una aceptación independiente (hasta 3 rondas de retrabajo).

## Qué obtienes

- el registro de preguntas y respuestas (pregunta, "if otherwise", opción recomendada, respuesta, estado);
- el prompt ensamblado con supuestos explícitos;
- la lista de valores con una fuente para cada número;
- los valores por defecto aplicados a las preguntas sin respuesta;
- el resultado de la tarea con "What was verified and what was not" (qué se verificó y qué no).

## Idioma

La skill responde en el idioma de tu prompt. Si indicas un idioma explícitamente ("answer in German"), cambia a ese idioma. Los registros internos (diario, etiquetas fijas de sección) permanecen en inglés.

## Límites

- hasta 10 preguntas por ejecución, hasta 5 por tarjeta `clarify`, hasta 4 opciones explícitas por pregunta;
- hasta 3 rondas de aceptación; después decide una persona;
- la confirmación nunca se toma por defecto.

## Cuándo se omiten las preguntas

Si los 4 criterios ya están cubiertos, no hay preguntas: la skill pide la confirmación de inmediato y luego ejecuta la tarea.
