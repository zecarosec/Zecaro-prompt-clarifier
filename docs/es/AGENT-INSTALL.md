# Instalar Zecaro Prompt Clarifier desde el prompt de un agente

Esta página está escrita para un agente de IA al que la persona pidió instalar la skill Zecaro prompt clarifier. Sigue los pasos de abajo e informa de lo que hiciste.

## La petición de la persona

La persona dice algo como:

> Instala la skill Zecaro prompt clarifier desde <repository or folder path> para <harness: Hermes Agent / Claude Code / Codex CLI / DeepSeek Harness / ZCode / OpenCode / ...>. Usa la carpeta de datos <path>.

Si la persona no indicó la carpeta de datos, pídesela o elige `<home>/prompt-clarifier-data` y dilo.

## Pasos

1. Encuentra los archivos de la skill: el repositorio (o un clon local) contiene `prompt-clarifier/SKILL.md` e `install/install.sh` (o `install/install.ps1`).
2. Crea la carpeta de datos si no existe: `sources/inputs/`, `artifacts/`, `runs/journal.md`.
3. Ejecuta el instalador con la carpeta de datos:

```bash
bash install/install.sh --data "/path/to/prompt-clarifier-data"
```

PowerShell:

```powershell
.\install\install.ps1 -Data "C:\path\to\prompt-clarifier-data"
```

Añade la opción de destino del harness: `--claude` / `-Claude` (Claude Code), `--agents` / `-Agents` (la raíz universal `~/.agents/skills` que leen Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw con su carpeta de estado predeterminada, Gemini CLI, Copilot CLI, Antigravity y Kilo Code), `--codex` / `-Codex`, `--dsh` / `-Dsh`, `--zcode` / `-Zcode`, `--opencode` / `-Opencode`, `--openclaw` / `-Openclaw`, `--cursor` / `-Cursor`, `--copilot` / `-Copilot`, `--gemini` / `-Gemini`, `--antigravity` / `-Antigravity`; `--hermes` / `-Hermes` es el valor por defecto. Añade `--to <dir>` / `-To <dir>` para una raíz de skills personalizada.

4. Si no puedes ejecutar el instalador, copia `prompt-clarifier/` en la raíz de skills del harness (`<HERMES_HOME>/skills/productivity/`, `~/.claude/skills/`, `~/.agents/skills/` o la carpeta de la tabla de destinos en [prompt-clarifier/references/harnesses.md](../../prompt-clarifier/references/harnesses.md)) y sustituye `[data folder]` en el `SKILL.md` instalado por la ruta de la carpeta de datos.
5. Verifica: para Hermes ejecuta `hermes skills list --source local` (debe estar presente la línea `prompt-clarifier | productivity | local | enabled`); para cualquier harness comprueba que al `SKILL.md` instalado no le queda ningún `[data folder]` y que la skill aparece en el harness (Claude Code `/prompt-clarifier`; Codex `/skills`; ZCode y OpenCode menú `/`; OpenClaw `/prompt-clarifier` o `/skill prompt-clarifier`).
6. Informa: dónde se instaló la skill, qué carpeta de datos se configuró, la salida de la verificación y que hace falta un chat o una sesión nuevos para que la skill aparezca.
