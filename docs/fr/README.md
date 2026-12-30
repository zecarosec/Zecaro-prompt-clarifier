# Zecaro Prompt Clarifier

**Zecaro prompt clarifier est une skill pour les agents de codage — Hermes Agent, Claude Code, Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw, Cursor, Copilot CLI, Gemini CLI, Antigravity et d'autres harness au standard Agent Skills — qui vérifie un prompt brouillon avant que l'agent ne l'exécute.**
Elle teste le prompt sur 4 critères (non-ambiguïté, complétude, données d'entrée, résultat attendu), pose des questions de clarification via l'outil de question du harness (`clarify` dans Hermes, `AskUserQuestion` dans Claude Code et ZCode, `request_user_input` dans Codex, `ask_user_question` dans DeepSeek Harness, `question` dans OpenCode, `ask_user` dans OpenClaw, Copilot CLI et Gemini CLI, un bloc texte si le harness n'en a pas), assemble le prompt affiné avec des hypothèses explicites et — après une confirmation explicite — exécute la tâche puis confie le résultat à une passe d'acceptation indépendante.

[English](../../README.md) · [Русский](../ru/README.md) · [Deutsch](../de/README.md) · [Français](../fr/README.md) · [Español](../es/README.md) · [Italiano](../it/README.md)

## Ce qu'elle fait

1. **Vérifie** le prompt brouillon sur 4 critères et distingue ce qui est énoncé, ce qui est déductible des fichiers et ce qui constitue une véritable lacune.
2. **Ne demande** que les lacunes : une carte d'outil de question porte 1 à 5 questions (plafonds par harness : Hermes 5, Claude Code et ZCode 4, Codex et OpenClaw 3), jusqu'à 10 par exécution ; chaque question comporte une phrase complète, une ligne "Why I ask" (pourquoi je demande), une ligne "If otherwise" (dans le cas contraire) et jusqu'à 4 options, la recommandée en premier. Une question ignorée retombe sur l'option recommandée et est listée comme prise par défaut.
3. **Assemble** le prompt affiné avec un bloc "Assumptions" (hypothèses), une liste "Values" (valeurs) où chaque nombre a une source, et les valeurs par défaut retenues à l'expiration du délai.
4. **Confirme** avec une carte d'outil de question ("Run it?" — seul un "Yes, run it" explicite déclenche la tâche).
5. **Exécute** la tâche et remet le résultat à un agent d'acceptation distinct (jusqu'à 3 tours de reprise).

## Prérequis

- Hermes Agent, Claude Code, Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw, Cursor, Copilot CLI, Gemini CLI, Antigravity ou un autre harness qui lit `SKILL.md` dans `.agents/skills` (les ports de chaque harness : [prompt-clarifier/references/harnesses.md](../../prompt-clarifier/references/harnesses.md)) ;
- des agents séparés pour les passes d'analyse, de revérification et d'acceptation (Hermes `delegate_task` ; Codex `spawn_agent` ; DeepSeek Harness `subagent` ; OpenCode `subagent` ; OpenClaw `sessions_spawn` ; sous-agents Claude Code, ZCode, Cursor et Copilot CLI) — sans eux, la skill fonctionne quand même et indique "analysis not delegated" dans la sortie ;
- Python 3.8+ — facultatif, uniquement pour l'utilitaire de dates `scripts/calendar.py`.

## Installation

Depuis la ligne de commande (bash — macOS, Linux, WSL, Git Bash) :

```bash
bash install/install.sh --data "$HOME/prompt-clarifier-data"
```

PowerShell (Windows) :

```powershell
.\install\install.ps1 -Data "$HOME\prompt-clarifier-data"
```

Pour les autres harness, ajoutez une option de cible : `--claude` (Claude Code), `--agents` (la racine universelle `~/.agents/skills` lue par Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw avec son dossier d'état par défaut, Gemini CLI, Copilot CLI, Antigravity et Kilo Code), `--codex`, `--dsh`, `--zcode`, `--opencode`, `--openclaw`, `--cursor`, `--copilot`, `--gemini`, `--antigravity` ; PowerShell : `-Claude`, `-Agents`, `-Codex`, `-Dsh`, `-Zcode`, `-Opencode`, `-Openclaw`, `-Cursor`, `-Copilot`, `-Gemini`, `-Antigravity`. Le tableau des options est dans [docs/INSTALL.md](INSTALL.md).

Ou demandez à votre agent : « Installe la skill Zecaro prompt clarifier depuis ce dépôt en suivant docs/AGENT-INSTALL.md. »

Détails, options, installation manuelle, mise à jour et désinstallation : [docs/INSTALL.md](INSTALL.md).

## Documentation

| Document | Ce qu'il couvre |
|---|---|
| [docs/INSTALL.md](INSTALL.md) | installation, options, dossier de données, mise à jour, désinstallation |
| [docs/USAGE.md](USAGE.md) | comment l'invoquer et ce que vous obtenez |
| [docs/HOW-IT-WORKS.md](HOW-IT-WORKS.md) | les 9 étapes, les agents séparés, les règles, l'acceptation, le journal |
| [docs/AGENT-INSTALL.md](AGENT-INSTALL.md) | un parcours court pour un agent qui installe la skill à partir d'un prompt |
| [prompt-clarifier/references/harnesses.md](../../prompt-clarifier/references/harnesses.md) | ports des harness : outils de question, délégation, correspondance des résultats, plafonds, dossiers d'installation |

Traductions : [Русский](../ru/README.md) · [Deutsch](../de/README.md) · [Français](../fr/README.md) · [Español](../es/README.md) · [Italiano](../it/README.md)

## Structure du dépôt

```text
prompt-clarifier/   the skill: SKILL.md, references/, templates/, scripts/
install/            install.sh and install.ps1
docs/               documentation (English source plus ru, de, fr, es, it)
```

## Licence

[Apache License 2.0](../../LICENSE) — voir aussi [NOTICE](../../NOTICE) et [THIRD-PARTY-NOTICES.md](../../THIRD-PARTY-NOTICES.md).
