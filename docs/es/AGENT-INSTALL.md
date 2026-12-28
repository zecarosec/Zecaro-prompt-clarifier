# Instalar prompt-clarifier desde el prompt de un agente

Esta página está escrita para un agente de IA al que la persona pidió instalar la skill prompt-clarifier. Sigue los pasos de abajo e informa de lo que hiciste.

## La petición de la persona

La persona dice algo como:

> Instala la skill prompt-clarifier desde <repository or folder path> para Hermes Agent (o Claude Code). Usa la carpeta de datos <path>.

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

Añade `--claude` / `-Claude` para instalar en Claude Code; añade `--to <dir>` / `-To <dir>` para una raíz de skills personalizada.

4. Si no puedes ejecutar el instalador, copia `prompt-clarifier/` en `<HERMES_HOME>/skills/productivity/` (o `~/.claude/skills/`) y sustituye `[data folder]` en el `SKILL.md` instalado por la ruta de la carpeta de datos.
5. Verifica: ejecuta `hermes skills list --source local` (debe estar presente la línea `prompt-clarifier | productivity | local | enabled`) o comprueba que al `SKILL.md` instalado no le queda ningún `[data folder]`.
6. Informa: dónde se instaló la skill, qué carpeta de datos se configuró, la salida de la verificación y que hace falta un chat nuevo para que la skill aparezca.
