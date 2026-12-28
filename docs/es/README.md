# prompt-clarifier

**Una skill para Hermes Agent y Claude Code que revisa un prompt en borrador antes de que el agente lo ejecute.**
Somete el prompt a 4 criterios (ausencia de ambigüedad, completitud, datos de entrada, resultado esperado), plantea preguntas de aclaración como tarjetas nativas `clarify`, ensambla el prompt refinado con supuestos explícitos y —tras una confirmación explícita— ejecuta la tarea y entrega el resultado a una pasada de aceptación independiente.

[English](../../README.md) · [Русский](../ru/README.md) · [Deutsch](../de/README.md) · [Français](../fr/README.md) · [Español](../es/README.md) · [Italiano](../it/README.md)

## Qué hace

1. **Comprueba** el prompt en borrador frente a 4 criterios y separa lo que está indicado, lo que se puede derivar de los archivos y lo que es una laguna real.
2. **Pregunta** solo por las lagunas: una tarjeta `clarify` lleva de 1 a 5 preguntas, hasta 10 por ejecución; cada pregunta tiene una frase completa, una línea "Why I ask" (por qué lo pregunto), una línea "If otherwise" (si es de otra manera) y hasta 4 opciones con la recomendada en primer lugar. Una pregunta omitida recurre a la opción recomendada y se lista como tomada por defecto.
3. **Ensambla** el prompt refinado con un bloque "Assumptions" (supuestos), una lista "Values" (valores) donde cada número tiene su fuente y los valores por defecto tomados al agotarse el tiempo.
4. **Confirma** con una tarjeta `clarify` ("Run it?" — solo un "Yes, run it" explícito inicia la tarea).
5. **Ejecuta** la tarea y entrega el resultado a un agente de aceptación aparte (hasta 3 rondas de retrabajo).

## Requisitos

- Hermes Agent o Claude Code;
- agentes separados para las pasadas de análisis, reverificación y aceptación (Hermes `delegate_task`, subagentes de Claude Code) — sin ellos la skill sigue funcionando e indica "analysis not delegated" en la salida;
- Python 3.8+ — opcional, solo para el ayudante de fechas `scripts/calendar.py`.

## Instalación

Desde la línea de comandos (bash — macOS, Linux, WSL, Git Bash):

```bash
bash install/install.sh --data "$HOME/prompt-clarifier-data"
```

PowerShell (Windows):

```powershell
.\install\install.ps1 -Data "$HOME\prompt-clarifier-data"
```

O pídeselo a tu agente: "Instala la skill prompt-clarifier desde este repositorio siguiendo docs/AGENT-INSTALL.md".

Detalles, opciones, instalación manual, actualización y eliminación: [docs/INSTALL.md](INSTALL.md).

## Documentación

| Documento | Qué cubre |
|---|---|
| [docs/INSTALL.md](INSTALL.md) | instalación, opciones, carpeta de datos, actualización, eliminación |
| [docs/USAGE.md](USAGE.md) | cómo invocarla y qué obtienes |
| [docs/HOW-IT-WORKS.md](HOW-IT-WORKS.md) | las 9 etapas, agentes separados, reglas, aceptación, diario |
| [docs/AGENT-INSTALL.md](AGENT-INSTALL.md) | una ruta breve para un agente que instala la skill desde un prompt |

Traducciones: [Русский](../ru/README.md) · [Deutsch](../de/README.md) · [Français](../fr/README.md) · [Español](../es/README.md) · [Italiano](../it/README.md)

## Estructura del repositorio

```text
prompt-clarifier/   the skill: SKILL.md, references/, templates/, scripts/
install/            install.sh and install.ps1
docs/               documentation (English source plus ru, de, fr, es, it)
```

## Licencia

[Apache License 2.0](../../LICENSE) — véase también [NOTICE](../../NOTICE) y [THIRD-PARTY-NOTICES.md](../../THIRD-PARTY-NOTICES.md).
