# Installer Zecaro Prompt Clarifier à partir d'un prompt d'agent

Cette page est écrite pour un agent IA à qui la personne a demandé d'installer la skill Zecaro prompt clarifier. Suivez les étapes ci-dessous et rendez compte de ce que vous avez fait.

## La demande de la personne

La personne dit quelque chose comme :

> Installe la skill Zecaro prompt clarifier depuis <repository or folder path> pour <harness : Hermes Agent / Claude Code / Codex CLI / DeepSeek Harness / ZCode / OpenCode / ...>. Utilise le dossier de données <path>.

Si la personne n'a pas nommé le dossier de données, demandez-le ou choisissez `<home>/prompt-clarifier-data` et dites-le.

## Étapes

1. Trouvez les fichiers de la skill : le dépôt (ou un clone local) contient `prompt-clarifier/SKILL.md` et `install/install.sh` (ou `install/install.ps1`).
2. Créez le dossier de données s'il n'existe pas : `sources/inputs/`, `artifacts/`, `runs/journal.md`.
3. Lancez l'installateur avec le dossier de données :

```bash
bash install/install.sh --data "/path/to/prompt-clarifier-data"
```

PowerShell :

```powershell
.\install\install.ps1 -Data "C:\path\to\prompt-clarifier-data"
```

Ajoutez l'option de cible du harness : `--claude` / `-Claude` (Claude Code), `--agents` / `-Agents` (la racine universelle `~/.agents/skills` lue par Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw avec son dossier d'état par défaut, Gemini CLI, Copilot CLI, Antigravity et Kilo Code), `--codex` / `-Codex`, `--dsh` / `-Dsh`, `--zcode` / `-Zcode`, `--opencode` / `-Opencode`, `--openclaw` / `-Openclaw`, `--cursor` / `-Cursor`, `--copilot` / `-Copilot`, `--gemini` / `-Gemini`, `--antigravity` / `-Antigravity` ; `--hermes` / `-Hermes` est la valeur par défaut. Ajoutez `--to <dir>` / `-To <dir>` pour une racine de skills personnalisée.

4. Si vous ne pouvez pas lancer l'installateur, copiez `prompt-clarifier/` dans la racine de skills du harness (`<HERMES_HOME>/skills/productivity/`, `~/.claude/skills/`, `~/.agents/skills/` ou le dossier du tableau des cibles dans [prompt-clarifier/references/harnesses.md](../../prompt-clarifier/references/harnesses.md)) et remplacez `[data folder]` dans le `SKILL.md` installé par le chemin du dossier de données.
5. Vérifiez : pour Hermes lancez `hermes skills list --source local` (la ligne `prompt-clarifier | productivity | local | enabled` doit être présente) ; pour tout harness contrôlez que le `SKILL.md` installé ne contient plus `[data folder]` et que la skill apparaît dans le harness (Claude Code `/prompt-clarifier` ; Codex `/skills` ; ZCode et OpenCode menu `/` ; OpenClaw `/prompt-clarifier` ou `/skill prompt-clarifier`).
6. Rendez compte : où la skill a été installée, quel dossier de données a été défini, la sortie de la vérification, et qu'un nouveau chat ou une nouvelle session est nécessaire pour que la skill apparaisse.
