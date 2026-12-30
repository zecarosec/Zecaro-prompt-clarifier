# Installation

Zecaro prompt clarifier est un dossier de fichiers texte plus un script Python facultatif. L'installateur le copie dans le dossier des skills de Hermes Agent, de Claude Code ou d'un autre harness au standard Agent Skills (Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw, Cursor, Copilot CLI, Gemini CLI, Antigravity, Kilo Code) et renseigne le chemin du dossier de données dans `SKILL.md`.

## Ce que fait l'installateur

1. Copie `prompt-clarifier/` dans le dossier de skills cible.
2. Met de côté une copie antérieure de la skill sous `skill-backups/prompt-clarifier.bak-<timestamp>` à côté du dossier skills (hors de l'arborescence que le harness scanne).
3. Remplace le marqueur `[data folder]` dans le `SKILL.md` installé par le chemin passé via `--data` / `-Data`.
4. Crée l'arborescence du dossier de données si elle manque : `sources/inputs/`, `artifacts/`, `runs/journal.md`.
5. Affiche la ligne `hermes skills list` lors d'une installation pour Hermes lorsque `hermes` se trouve dans le PATH.

## Prérequis

- Hermes Agent, Claude Code ou un autre harness du tableau des ports dans [prompt-clarifier/references/harnesses.md](../../prompt-clarifier/references/harnesses.md).
- bash (macOS, Linux, WSL, Git Bash sous Windows) ou PowerShell 5+ (Windows).
- Python n'est pas requis : l'installateur n'utilise Python que s'il est présent, sinon `sed`.

## Installer avec l'installateur (Hermes)

bash :

```bash
git clone <repository-url> prompt-clarifier-src
cd prompt-clarifier-src
bash install/install.sh --data "/path/to/prompt-clarifier-data"
```

PowerShell :

```powershell
git clone <repository-url> prompt-clarifier-src
cd prompt-clarifier-src
.\install\install.ps1 -Data "C:\path\to\prompt-clarifier-data"
```

Où cela va : `$HERMES_HOME/skills/productivity/prompt-clarifier`. Si `HERMES_HOME` n'est pas défini : `~/.hermes` sous macOS et Linux, `%LOCALAPPDATA%\hermes` sous Windows.

Autres cibles : `--claude` (Claude Code), `--agents` (la racine universelle `~/.agents/skills` lue par Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw avec son dossier d'état par défaut, Gemini CLI, Copilot CLI, Antigravity et Kilo Code), `--codex`, `--dsh`, `--zcode`, `--opencode`, `--openclaw`, `--cursor`, `--copilot`, `--gemini`, `--antigravity` — voir le tableau des options ci-dessous.

## Installer pour Claude Code et d'autres harness

bash :

```bash
bash install/install.sh --claude --data "$HOME/prompt-clarifier-data"
```

PowerShell :

```powershell
.\install\install.ps1 -Claude -Data "$HOME\prompt-clarifier-data"
```

La cible est `~/.claude/skills/prompt-clarifier`.

Autres harness : `bash install/install.sh --agents --data "$HOME/prompt-clarifier-data"` installe dans la racine universelle `~/.agents/skills/prompt-clarifier` ; pour les dossiers propres à chaque harness, utilisez `--dsh`, `--zcode`, `--opencode`, `--openclaw`, `--cursor`, `--copilot`, `--gemini` ou `--antigravity`. PowerShell accepte `-Agents`, `-Codex`, `-Dsh`, `-Zcode`, `-Opencode`, `-Openclaw`, `-Cursor`, `-Copilot`, `-Gemini`, `-Antigravity` ; `-Hermes` et `-Claude` existent aussi.

## Options de l'installateur

| Option (bash) | Option (PowerShell) | Signification |
|---|---|---|
| `--data <dir>` | `-Data <dir>` | le dossier de données ; remplace `[data folder]` dans `SKILL.md` |
| `--hermes` | `-Hermes` | installer pour Hermes (par défaut) : `<HERMES_HOME>/skills/productivity` |
| `--claude` | `-Claude` | installer pour Claude Code : `~/.claude/skills` |
| `--agents` | `-Agents` | racine universelle `~/.agents/skills` (Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw avec son dossier d'état par défaut, Gemini CLI, Copilot CLI, Antigravity, Kilo Code) |
| `--codex` | `-Codex` | même racine universelle pour Codex CLI (`$CODEX_HOME/skills` est obsolète) |
| `--dsh` | `-Dsh` | DeepSeek Harness : `~/.dsh/skills` |
| `--zcode` | `-Zcode` | ZCode : `~/.zcode/skills` |
| `--opencode` | `-Opencode` | OpenCode : `~/.config/opencode/skills` |
| `--openclaw` | `-Openclaw` | OpenClaw : `$OPENCLAW_STATE_DIR/skills` ou `~/.openclaw/skills` |
| `--cursor` | `-Cursor` | Cursor : `~/.cursor/skills` |
| `--copilot` | `-Copilot` | Copilot CLI : `~/.copilot/skills` |
| `--gemini` | `-Gemini` | Gemini CLI : `~/.gemini/skills` |
| `--antigravity` | `-Antigravity` | Antigravity : `~/.gemini/config/skills` |
| `--to <dir>` | `-To <dir>` | installer dans une racine de skills personnalisée |
| `-h`, `--help` | — | afficher l'aide |

## Sans l'installateur

Copiez le dossier et remplacez le marqueur à la main :

```bash
mkdir -p "$HERMES_HOME/skills/productivity"
cp -r prompt-clarifier "$HERMES_HOME/skills/productivity/"
sed -i 's|\[data folder\]|/path/to/prompt-clarifier-data|g' \
  "$HERMES_HOME/skills/productivity/prompt-clarifier/SKILL.md"
```

Windows (PowerShell) :

```powershell
Copy-Item -Recurse prompt-clarifier "$env:LOCALAPPDATA\hermes\skills\productivity\prompt-clarifier"
(Get-Content "$env:LOCALAPPDATA\hermes\skills\productivity\prompt-clarifier\SKILL.md" -Raw) `
  -replace '\[data folder\]', 'C:\path\to\prompt-clarifier-data' |
  Set-Content "$env:LOCALAPPDATA\hermes\skills\productivity\prompt-clarifier\SKILL.md" -Encoding UTF8 -NoNewline
```

## Le dossier de données

Le dossier de données est l'endroit où la skill conserve ses fichiers de travail. Créez-le une fois :

```bash
mkdir -p "/path/to/prompt-clarifier-data/sources/inputs" \
         "/path/to/prompt-clarifier-data/artifacts" \
         "/path/to/prompt-clarifier-data/runs"
touch "/path/to/prompt-clarifier-data/runs/journal.md"
```

- `sources/inputs/` — prompts brouillons et fichiers d'entrée ;
- `artifacts/<YYYY-MM-DD>-<topic>/` — résultats des exécutions et fichiers de remise `prompt.md` ;
- `runs/journal.md` — le journal des exécutions, en ajout seul.

## Installer à partir d'un prompt d'agent

Demandez à votre agent d'installer la skill. La consigne courte destinée à l'agent se trouve dans [AGENT-INSTALL.md](AGENT-INSTALL.md).

## Vérifier

```bash
hermes skills list --source local
```

Pour Hermes, la liste doit afficher `prompt-clarifier | productivity | local | enabled`. Dans tout harness, le `SKILL.md` installé ne doit plus contenir `[data folder]` ; ouvrez un nouveau chat ou une nouvelle session et invoquez la skill (`/prompt-clarifier` dans Hermes, Claude Code, Copilot CLI et Antigravity ; `/prompt-clarifier` ou `/skill prompt-clarifier` dans OpenClaw ; `$prompt-clarifier` ou `/skills` dans Codex CLI ; le menu `/` dans ZCode et OpenCode) ou dites "clarify this prompt: ..." ou «уточни задачу: ...».

## Mise à jour

Relancez l'installateur après avoir récupéré la nouvelle version : la copie précédente est conservée sous `skill-backups/prompt-clarifier.bak-<timestamp>`. Le dossier de données n'est pas touché.

## Désinstallation

```bash
rm -rf "$HERMES_HOME/skills/productivity/prompt-clarifier"
```

Le dossier de données est conservé.

## Dépannage

- **La skill n'apparaît pas dans la liste.** Redémarrez Hermes Desktop (ou exécutez `/exit` et relancez `hermes`) ou démarrez une nouvelle session dans votre harness, pour que la skill apparaisse dans les nouveaux chats.
- **SKILL.md contient encore `[data folder]`.** L'installateur a été exécuté sans `--data` / `-Data` ; relancez-le avec l'option ou remplacez le marqueur à la main.
- **`hermes skills list` tronque les noms longs.** Comparez par préfixe.
