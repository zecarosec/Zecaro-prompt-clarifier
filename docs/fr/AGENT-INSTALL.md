# Installer prompt-clarifier à partir d'un prompt d'agent

Cette page est écrite pour un agent IA à qui la personne a demandé d'installer la skill prompt-clarifier. Suivez les étapes ci-dessous et rendez compte de ce que vous avez fait.

## La demande de la personne

La personne dit quelque chose comme :

> Installe la skill prompt-clarifier depuis <repository or folder path> pour Hermes Agent (ou Claude Code). Utilise le dossier de données <path>.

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

Ajoutez `--claude` / `-Claude` pour installer pour Claude Code ; ajoutez `--to <dir>` / `-To <dir>` pour une racine de skills personnalisée.

4. Si vous ne pouvez pas lancer l'installateur, copiez `prompt-clarifier/` dans `<HERMES_HOME>/skills/productivity/` (ou `~/.claude/skills/`) et remplacez `[data folder]` dans le `SKILL.md` installé par le chemin du dossier de données.
5. Vérifiez : lancez `hermes skills list --source local` (la ligne `prompt-clarifier | productivity | local | enabled` doit être présente) ou contrôlez que le `SKILL.md` installé ne contient plus `[data folder]`.
6. Rendez compte : où la skill a été installée, quel dossier de données a été défini, la sortie de la vérification, et qu'un nouveau chat est nécessaire pour que la skill apparaisse.
