# Cómo funciona

## Etapas

| # | Etapa | Qué se obtiene |
|---|---|---|
| 1 | Revisión | un mapa sobre 4 criterios: ausencia de ambigüedad, completitud, datos de entrada, resultado esperado |
| 2 | Utilizable / no utilizable | "usable, no questions" (utilizable, sin preguntas) o una lista de lagunas |
| 3 | Preguntas | tarjeta(s) de la herramienta de preguntas: hasta el límite del harness por llamada (Hermes 5, Claude Code/ZCode 4, Codex 3, OpenClaw 3), campos estructurados en líneas separadas |
| 4 | Ensamblaje | `package.md` en la carpeta de la ejecución: el prompt refinado y el bloque "Assumptions" (supuestos) |
| 4a | Valores | cada valor técnico y de contenido con su fuente |
| 4b | Verificación de valores | veredicto por valor: con fuente, por defecto, contradice su fuente, sin fuente |
| 5 | Reverificación | "usable" o nuevas preguntas |
| 6 | Entrega | el prompt, los supuestos y un "Yes, run it" explícito |
| 7 | Ejecución | el resultado de la tarea en `artifacts/<YYYY-MM-DD>-<topic>/` |

## Agentes separados

- **Análisis** (etapas 1, 3, 4) lo realiza un agente separado con un contexto limpio; el orquestador solo muestra sus preguntas y transmite las respuestas literalmente. El agente de análisis se continúa con las respuestas donde el harness puede continuar un agente (Hermes `delegate_task` continue, Codex `send_input`, DeepSeek Harness `send_message`, OpenCode `subagent` con sessionID, OpenClaw `sessions_send`); en Claude Code, ZCode, Cursor y Copilot CLI un nuevo agente de ensamblaje recibe el brief completo y se indica la sustitución.
- **Reverificación** (etapa 5) pasa a otro agente separado, nunca al ensamblador.
- **Aceptación** es un tercer agente que recibe solo la entrada, el resultado y las reglas de aceptación.
- Si un agente separado no está disponible, la skill hace el trabajo por sí misma y lo indica en la salida ("analysis not delegated", "re-check not delegated").

## Archivos de la skill

| Archivo | Qué contiene |
|---|---|
| `SKILL.md` | la instrucción para el agente: etapas, reglas de preguntas, entrega, diario |
| `references/rules.md` | 63 reglas numeradas con causas, comprobaciones y fuentes |
| `references/stages.md` | el mapa de etapas: entradas, salidas, ejecutores, aceptación, reglas ante fallos |
| `references/acceptance.md` | las reglas de aceptación para el aceptador independiente |
| `references/samples.md` | técnicas tomadas de proyectos abiertos y por qué funcionan |
| `references/harnesses.md` | los puertos de cada harness: herramientas de preguntas, delegación, correspondencia de resultados, límites, carpetas de instalación |
| `references/zecaro-project.md` | un expediente de dominio de ejemplo para una familia de proyectos |
| `templates/analysis-questions.schema.json` | el esquema de salida del agente de análisis |
| `scripts/calendar.py` | el ayudante de bloques de fecha y calendario |

## Diario y revisión periódica

Cada ejecución añade una entrada a `runs/journal.md` con un formato fijo (versión de la skill, entrada, resultado, delegación, aceptación, coste por etapa, ediciones de la persona, coste total, tiempo). Una revisión semanal lee el diario y `artifacts/` y escribe un informe en `runs/review-<YYYY-MM-DD>.md` con cifras, las mejores y las peores ejecuciones, noticias del mercado y como máximo 3 cambios respaldados por evidencia.

## Presupuesto

Una ejecución cuesta unos $0,0065 en el pico según los precios de DeepSeek a 2026-11-25; con el modo de razonamiento supón x2–3. El límite por ejecución es de $0,10 (estimación; máximo medido $0,10, media $0,051 en 16 ejecuciones). Las claves las gestiona el harness, no la skill (Hermes `hermes auth`; Claude Code inicio de sesión o `ANTHROPIC_API_KEY`; Codex inicio de sesión o `OPENAI_API_KEY`; DeepSeek Harness y ZCode su propio inicio de sesión; OpenClaw claves de proveedor en su configuración) y nunca se imprimen. El coste solo se indica cuando el harness lo informa; si no, se marca como estimación.

## Reglas y honestidad

El reglamento completo es `references/rules.md`; las reglas de aceptación son `references/acceptance.md`. Cuando la delegación falla o falta algún dato, la skill lo dice en la salida en lugar de sustituirlo en silencio.
