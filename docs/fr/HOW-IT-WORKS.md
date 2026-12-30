# Fonctionnement

## Étapes

| # | Étape | Ce qui en sort |
|---|---|---|
| 1 | Vérification | une carte sur 4 critères : non-ambiguïté, complétude, données d'entrée, résultat attendu |
| 2 | Utilisable / non utilisable | "usable, no questions" ou une liste de lacunes |
| 3 | Questions | carte(s) de l'outil de question : jusqu'au plafond du harness par appel (Hermes 5, Claude Code/ZCode 4, Codex 3, OpenClaw 3), champs structurés affichés sur des lignes séparées |
| 4 | Assemblage | `package.md` dans le dossier de l'exécution : le prompt affiné et le bloc "Assumptions" |
| 4a | Values (valeurs) | chaque valeur technique et de contenu avec sa source |
| 4b | Values check (contrôle des valeurs) | verdict par valeur : sourcée, par défaut, contredit sa source, sans source |
| 5 | Revérification | "usable" ou de nouvelles questions |
| 6 | Remise | le prompt, les hypothèses et un "Yes, run it" explicite |
| 7 | Exécution | le résultat de la tâche dans `artifacts/<YYYY-MM-DD>-<topic>/` |

## Agents séparés

- **Analyse** (étapes 1, 3, 4) : réalisée par un agent séparé au contexte propre ; l'orchestrateur se contente d'afficher ses questions et de relayer les réponses mot pour mot. L'agent d'analyse est poursuivi avec les réponses là où le harness peut poursuivre un agent (Hermes `delegate_task` continue, Codex `send_input`, DeepSeek Harness `send_message`, OpenCode `subagent` avec sessionID, OpenClaw `sessions_send`) ; dans Claude Code, ZCode, Cursor et Copilot CLI un nouvel agent d'assemblage reçoit le brief complet et la substitution est indiquée.
- **Revérification** (étape 5) : confiée à un autre agent séparé, jamais à l'assembleur.
- **Acceptation** : un troisième agent qui ne reçoit que l'entrée, le résultat et les règles d'acceptation.
- Si un agent séparé n'est pas disponible, la skill fait le travail elle-même et l'indique dans la sortie ("analysis not delegated", "re-check not delegated").

## Fichiers de la skill

| Fichier | Ce qu'il contient |
|---|---|
| `SKILL.md` | la consigne pour l'agent : étapes, règles de questionnement, remise, journal |
| `references/rules.md` | 63 règles numérotées avec causes, contrôles et sources |
| `references/stages.md` | la carte des étapes : entrées, sorties, exécutants, acceptation, règles en cas d'échec |
| `references/acceptance.md` | les règles d'acceptation pour l'accepteur indépendant |
| `references/samples.md` | techniques empruntées à des projets ouverts et pourquoi elles fonctionnent |
| `references/harnesses.md` | les ports de chaque harness : outils de question, délégation, correspondance des résultats, plafonds, dossiers d'installation |
| `references/zecaro-project.md` | un exemple de dossier de domaine pour une famille de projets |
| `templates/analysis-questions.schema.json` | le schéma de sortie de l'agent d'analyse |
| `scripts/calendar.py` | l'utilitaire de blocs de date et de calendrier |

## Journal et revue régulière

Chaque exécution ajoute une entrée à `runs/journal.md` dans un format fixe (version de la skill, entrée, résultat, délégation, acceptation, coût par étape, modifications de la personne, coût total, durée). Une revue hebdomadaire lit le journal et `artifacts/` et écrit un rapport dans `runs/review-<YYYY-MM-DD>.md` avec des chiffres, les meilleures et les pires exécutions, les nouvelles du marché et au plus 3 changements appuyés sur des preuves.

## Budget

Une exécution coûte environ 0,0065 $ au pic, aux tarifs DeepSeek du 2026-11-25 ; avec le mode réflexion, comptez x2–3. La limite par exécution est de 0,10 $ (estimation ; maximum mesuré 0,10 $, moyenne 0,051 $ sur 16 exécutions). Les clés sont gérées par le harness, pas par la skill (Hermes `hermes auth` ; Claude Code connexion ou `ANTHROPIC_API_KEY` ; Codex connexion ou `OPENAI_API_KEY` ; DeepSeek Harness et ZCode connexion propre ; OpenClaw clés de fournisseur dans sa configuration) et ne sont jamais affichées. Le coût n'est indiqué que si le harness le rapporte ; sinon il est marqué comme estimation.

## Règles et honnêteté

Le recueil complet des règles est `references/rules.md` ; les règles d'acceptation sont dans `references/acceptance.md`. Lorsqu'une délégation échoue ou qu'un sujet manque, la skill le dit dans la sortie au lieu de substituer silencieusement.
