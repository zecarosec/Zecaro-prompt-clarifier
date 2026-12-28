# Instalación

prompt-clarifier es una carpeta de archivos de texto más un script de Python opcional. El instalador la copia en la carpeta de skills de Hermes Agent o Claude Code y rellena la ruta de la carpeta de datos en `SKILL.md`.

## Qué hace el instalador

1. Copia `prompt-clarifier/` en la carpeta de skills de destino.
2. Aparta una copia anterior de la skill a `skill-backups/prompt-clarifier.bak-<timestamp>` junto a la carpeta skills (fuera del árbol de skills que escanea Hermes).
3. Sustituye el marcador `[data folder]` en el `SKILL.md` instalado por la ruta pasada mediante `--data` / `-Data`.
4. Crea la estructura de la carpeta de datos si falta: `sources/inputs/`, `artifacts/`, `runs/journal.md`.
5. Imprime la línea de `hermes skills list` cuando `hermes` está en el PATH.

## Requisitos

- Hermes Agent o Claude Code.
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

## Instalar para Claude Code

bash:

```bash
bash install/install.sh --claude --data "$HOME/prompt-clarifier-data"
```

PowerShell:

```powershell
.\install\install.ps1 -Claude -Data "$HOME\prompt-clarifier-data"
```

El destino es `~/.claude/skills/prompt-clarifier`.

## Opciones del instalador

| Opción (bash) | Opción (PowerShell) | Significado |
|---|---|---|
| `--data <dir>` | `-Data <dir>` | la carpeta de datos; sustituye `[data folder]` en `SKILL.md` |
| `--claude` | `-Claude` | instala para Claude Code (`~/.claude/skills`) |
| `--hermes` | — | instala para Hermes (por defecto) |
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

La lista debe mostrar `prompt-clarifier | productivity | local | enabled`. Después abre un chat nuevo y di "clarify this prompt: ..." o «уточни задачу: ...».

## Actualizar

Vuelve a ejecutar el instalador después de traer la versión nueva: la copia anterior se conserva como `skill-backups/prompt-clarifier.bak-<timestamp>`. La carpeta de datos no se toca.

## Desinstalar

```bash
rm -rf "$HERMES_HOME/skills/productivity/prompt-clarifier"
```

La carpeta de datos permanece.

## Solución de problemas

- **La skill no aparece en la lista.** Reinicia Hermes Desktop (o ejecuta `/exit` y arranca `hermes` de nuevo) para que la skill aparezca en los chats nuevos.
- **SKILL.md sigue conteniendo `[data folder]`.** El instalador se ejecutó sin `--data` / `-Data`; vuelve a ejecutarlo con la opción o sustituye el marcador a mano.
- **`hermes skills list` recorta los nombres largos.** Compara por prefijo.
