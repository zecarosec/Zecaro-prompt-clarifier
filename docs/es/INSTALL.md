# Instalación

Zecaro prompt clarifier es una carpeta de archivos de texto más un script de Python opcional. El instalador la copia en la carpeta de skills de Hermes Agent, Claude Code u otro harness del estándar Agent Skills (Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw, Cursor, Copilot CLI, Gemini CLI, Antigravity, Kilo Code) y rellena la ruta de la carpeta de datos en `SKILL.md`.

## Qué hace el instalador

1. Copia `prompt-clarifier/` en la carpeta de skills de destino.
2. Aparta una copia anterior de la skill a `skill-backups/prompt-clarifier.bak-<timestamp>` junto a la carpeta skills (fuera del árbol de skills que escanea el harness).
3. Sustituye el marcador `[data folder]` en el `SKILL.md` instalado por la ruta pasada mediante `--data` / `-Data`.
4. Crea la estructura de la carpeta de datos si falta: `sources/inputs/`, `artifacts/`, `runs/journal.md`.
5. Imprime la línea de `hermes skills list` cuando se instala para Hermes y `hermes` está en el PATH.

## Requisitos

- Hermes Agent, Claude Code o otro harness de la tabla de puertos en [prompt-clarifier/references/harnesses.md](../../prompt-clarifier/references/harnesses.md).
- bash (macOS, Linux, WSL, Git Bash en Windows) o PowerShell 5+ (Windows).
- Python no es necesario: el instalador usa Python solo si está presente; si no, `sed`.

## Instalar con el instalador (Hermes)

bash:

```bash
git clone <repository-url> prompt-clarifier-src
cd prompt-clarifier-src
bash install/install.sh --data "/path/to/prompt-clarifier-data"
```

PowerShell:

```powershell
git clone <repository-url> prompt-clarifier-src
cd prompt-clarifier-src
.\install\install.ps1 -Data "C:\path\to\prompt-clarifier-data"
```

Dónde queda: `$HERMES_HOME/skills/productivity/prompt-clarifier`. Cuando `HERMES_HOME` no está definido: `~/.hermes` en macOS y Linux, `%LOCALAPPDATA%\hermes` en Windows.

Otros destinos: `--claude` (Claude Code), `--agents` (la raíz universal `~/.agents/skills` que leen Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw con su carpeta de estado predeterminada, Gemini CLI, Copilot CLI, Antigravity y Kilo Code), `--codex`, `--dsh`, `--zcode`, `--opencode`, `--openclaw`, `--cursor`, `--copilot`, `--gemini`, `--antigravity` — véase la tabla de opciones abajo.

## Instalar para Claude Code y otros harness

bash:

```bash
bash install/install.sh --claude --data "$HOME/prompt-clarifier-data"
```

PowerShell:

```powershell
.\install\install.ps1 -Claude -Data "$HOME\prompt-clarifier-data"
```

El destino es `~/.claude/skills/prompt-clarifier`.

Otros harness: `bash install/install.sh --agents --data "$HOME/prompt-clarifier-data"` instala en la raíz universal `~/.agents/skills/prompt-clarifier`; para las carpetas propias de cada harness usa `--dsh`, `--zcode`, `--opencode`, `--openclaw`, `--cursor`, `--copilot`, `--gemini` o `--antigravity`. PowerShell acepta `-Agents`, `-Codex`, `-Dsh`, `-Zcode`, `-Opencode`, `-Openclaw`, `-Cursor`, `-Copilot`, `-Gemini`, `-Antigravity`; `-Hermes` y `-Claude` también existen.

## Opciones del instalador

| Opción (bash) | Opción (PowerShell) | Significado |
|---|---|---|
| `--data <dir>` | `-Data <dir>` | la carpeta de datos; sustituye `[data folder]` en `SKILL.md` |
| `--hermes` | `-Hermes` | instala para Hermes (por defecto): `<HERMES_HOME>/skills/productivity` |
| `--claude` | `-Claude` | instala para Claude Code: `~/.claude/skills` |
| `--agents` | `-Agents` | raíz universal `~/.agents/skills` (Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw con su carpeta de estado predeterminada, Gemini CLI, Copilot CLI, Antigravity, Kilo Code) |
| `--codex` | `-Codex` | la misma raíz universal para Codex CLI (`$CODEX_HOME/skills` está obsoleto) |
| `--dsh` | `-Dsh` | DeepSeek Harness: `~/.dsh/skills` |
| `--zcode` | `-Zcode` | ZCode: `~/.zcode/skills` |
| `--opencode` | `-Opencode` | OpenCode: `~/.config/opencode/skills` |
| `--openclaw` | `-Openclaw` | OpenClaw: `$OPENCLAW_STATE_DIR/skills` o `~/.openclaw/skills` |
| `--cursor` | `-Cursor` | Cursor: `~/.cursor/skills` |
| `--copilot` | `-Copilot` | Copilot CLI: `~/.copilot/skills` |
| `--gemini` | `-Gemini` | Gemini CLI: `~/.gemini/skills` |
| `--antigravity` | `-Antigravity` | Antigravity: `~/.gemini/config/skills` |
| `--to <dir>` | `-To <dir>` | instala en una raíz de skills personalizada |
| `-h`, `--help` | — | muestra la ayuda |

## Sin el instalador

Copia la carpeta y sustituye el marcador a mano:

```bash
mkdir -p "$HERMES_HOME/skills/productivity"
cp -r prompt-clarifier "$HERMES_HOME/skills/productivity/"
sed -i 's|\[data folder\]|/path/to/prompt-clarifier-data|g' \
  "$HERMES_HOME/skills/productivity/prompt-clarifier/SKILL.md"
```

Windows (PowerShell):

```powershell
Copy-Item -Recurse prompt-clarifier "$env:LOCALAPPDATA\hermes\skills\productivity\prompt-clarifier"
(Get-Content "$env:LOCALAPPDATA\hermes\skills\productivity\prompt-clarifier\SKILL.md" -Raw) `
  -replace '\[data folder\]', 'C:\path\to\prompt-clarifier-data' |
  Set-Content "$env:LOCALAPPDATA\hermes\skills\productivity\prompt-clarifier\SKILL.md" -Encoding UTF8 -NoNewline
```

## La carpeta de datos

La carpeta de datos es donde la skill guarda sus archivos de trabajo. Créala una vez:

```bash
mkdir -p "/path/to/prompt-clarifier-data/sources/inputs" \
         "/path/to/prompt-clarifier-data/artifacts" \
         "/path/to/prompt-clarifier-data/runs"
touch "/path/to/prompt-clarifier-data/runs/journal.md"
```

- `sources/inputs/` — prompts en borrador y archivos de entrada;
- `artifacts/<YYYY-MM-DD>-<topic>/` — resultados de las ejecuciones y archivos de entrega `prompt.md`;
- `runs/journal.md` — el diario de ejecuciones, que solo admite adiciones (append-only).

## Instalar desde el prompt de un agente

Pide a tu agente que instale la skill. La instrucción breve para el agente es [AGENT-INSTALL.md](AGENT-INSTALL.md).

## Verificar

```bash
hermes skills list --source local
```

Para Hermes la lista debe mostrar `prompt-clarifier | productivity | local | enabled`. En cualquier harness el `SKILL.md` instalado no debe contener ya `[data folder]`; abre un chat o una sesión nuevos e invoca la skill (`/prompt-clarifier` en Hermes, Claude Code, Copilot CLI y Antigravity; `/prompt-clarifier` o `/skill prompt-clarifier` en OpenClaw; `$prompt-clarifier` o `/skills` en Codex CLI; el menú `/` en ZCode y OpenCode) o di "clarify this prompt: ..." o «уточни задачу: ...».

## Actualizar

Vuelve a ejecutar el instalador después de traer la versión nueva: la copia anterior se conserva como `skill-backups/prompt-clarifier.bak-<timestamp>`. La carpeta de datos no se toca.

## Desinstalar

```bash
rm -rf "$HERMES_HOME/skills/productivity/prompt-clarifier"
```

La carpeta de datos permanece.

## Solución de problemas

- **La skill no aparece en la lista.** Reinicia Hermes Desktop (o ejecuta `/exit` y arranca `hermes` de nuevo) o inicia una sesión nueva en tu harness, para que la skill aparezca en los chats nuevos.
- **SKILL.md sigue conteniendo `[data folder]`.** El instalador se ejecutó sin `--data` / `-Data`; vuelve a ejecutarlo con la opción o sustituye el marcador a mano.
- **`hermes skills list` recorta los nombres largos.** Compara por prefijo.
