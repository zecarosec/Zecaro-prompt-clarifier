# prompt-clarifier

**Une skill pour Hermes Agent et Claude Code qui vérifie un prompt brouillon avant que l'agent ne l'exécute.**
Elle teste le prompt sur 4 critères (non-ambiguïté, complétude, données d'entrée, résultat attendu), pose des questions de clarification sous forme de cartes `clarify` natives, assemble le prompt affiné avec des hypothèses explicites et — après une confirmation explicite — exécute la tâche puis confie le résultat à une passe d'acceptation indépendante.

[English](../../README.md) · [Русский](../ru/README.md) · [Deutsch](../de/README.md) · [Français](../fr/README.md) · [Español](../es/README.md) · [Italiano](../it/README.md)

## Ce qu'elle fait

1. **Vérifie** le prompt brouillon sur 4 critères et distingue ce qui est énoncé, ce qui est déductible des fichiers et ce qui constitue une véritable lacune.
2. **Ne demande** que les lacunes : une carte `clarify` porte 1 à 5 questions, jusqu'à 10 par exécution ; chaque question comporte une phrase complète, une ligne "Why I ask" (pourquoi je demande), une ligne "If otherwise" (dans le cas contraire) et jusqu'à 4 options, la recommandée en premier. Une question ignorée retombe sur l'option recommandée et est listée comme prise par défaut.
3. **Assemble** le prompt affiné avec un bloc "Assumptions" (hypothèses), une liste "Values" (valeurs) où chaque nombre a une source, et les valeurs par défaut retenues à l'expiration du délai.
4. **Confirme** avec une carte `clarify` ("Run it?" — seul un "Yes, run it" explicite déclenche la tâche).
5. **Exécute** la tâche et remet le résultat à un agent d'acceptation distinct (jusqu'à 3 tours de reprise).

## Prérequis

- Hermes Agent ou Claude Code ;
- des agents séparés pour les passes d'analyse, de revérification et d'acceptation (Hermes `delegate_task`, sous-agents Claude Code) — sans eux, la skill fonctionne quand même et indique "analysis not delegated" dans la sortie ;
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

Ou demandez à votre agent : « Installe la skill prompt-clarifier depuis ce dépôt en suivant docs/AGENT-INSTALL.md. »

Détails, options, installation manuelle, mise à jour et désinstallation : [docs/INSTALL.md](INSTALL.md).

## Documentation

| Document | Ce qu'il couvre |
|---|---|
| [docs/INSTALL.md](INSTALL.md) | installation, options, dossier de données, mise à jour, désinstallation |
| [docs/USAGE.md](USAGE.md) | comment l'invoquer et ce que vous obtenez |
| [docs/HOW-IT-WORKS.md](HOW-IT-WORKS.md) | les 9 étapes, les agents séparés, les règles, l'acceptation, le journal |
| [docs/AGENT-INSTALL.md](AGENT-INSTALL.md) | un parcours court pour un agent qui installe la skill à partir d'un prompt |

Traductions : [Русский](../ru/README.md) · [Deutsch](../de/README.md) · [Français](../fr/README.md) · [Español](../es/README.md) · [Italiano](../it/README.md)

## Structure du dépôt

```text
prompt-clarifier/   the skill: SKILL.md, references/, templates/, scripts/
install/            install.sh and install.ps1
docs/               documentation (English source plus ru, de, fr, es, it)
```

## Licence

[Apache License 2.0](../../LICENSE) — voir aussi [NOTICE](../../NOTICE) et [THIRD-PARTY-NOTICES.md](../../THIRD-PARTY-NOTICES.md).
