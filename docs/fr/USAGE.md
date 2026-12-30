# Utilisation

## Comment l'invoquer

Dites ce que vous voulez dans la langue dans laquelle vous écrirez le prompt :

- "check my prompt", "clarify this prompt", "turn this into an agent task" ;
- «уточни», «уточни задачу», «подумай как», «проверь мой промпт», «уточни промпт» ;
- ou tapez `/prompt-clarifier` (dans Codex CLI, ZCode et OpenClaw : `$prompt-clarifier` ; Codex l'affiche aussi sous `/skills` ; OpenClaw accepte aussi `/skill prompt-clarifier`) et collez le brouillon.

Zecaro prompt clarifier tourne dans Hermes Agent, Claude Code, Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw, Cursor, Copilot CLI, Gemini CLI et Antigravity ; les noms d'outils et les limites de chaque harness sont dans [prompt-clarifier/references/harnesses.md](../../prompt-clarifier/references/harnesses.md).

Ne l'invoquez pas lorsque le prompt est déjà complet et que vous voulez simplement que la tâche soit faite, ni lorsque vous avez besoin d'une réponse plutôt que d'un prompt.

## Ce qui se passe

1. **Vérification.** Le brouillon est vérifié sur 4 critères : non-ambiguïté, complétude, données d'entrée, résultat attendu. Ce qui est déjà énoncé ou déductible des fichiers n'est pas demandé.
2. **Questions.** Seules les véritables lacunes deviennent des questions. Une carte d'outil de question porte 1 à 5 questions (plafonds par harness : Hermes 5, Claude Code et ZCode 4, Codex et OpenClaw 3), jusqu'à 10 par exécution. Chaque question affiche le groupe ou l'en-tête, la phrase de la question, "Why I ask" (pourquoi je demande) et "If otherwise" (dans le cas contraire), ainsi que jusqu'à 4 options, la recommandée en premier. "Other" (autre) est intégré — saisissez-y votre propre réponse.
3. **Votre réponse, ou la valeur par défaut.** Une question ignorée prend l'option recommandée et est inscrite dans la liste "Taken by default" (prises par défaut). Une carte fermée (`cancelled`) arrête l'exécution. Une carte expirée conserve les réponses que vous avez verrouillées et applique la valeur par défaut au reste. Une carte que le harness ferme lui-même (Claude Code après environ 60 secondes, ZCode après 5 minutes, OpenClaw renvoyant `no_answer`) compte comme ignorée.
4. **Assemblage.** Vous obtenez le prompt affiné, la liste "Assumptions" (hypothèses), la liste "Values" (valeurs) et "Taken by default".
5. **Confirmation.** Une carte d'outil de question demande "Run it?" (lancer ?) avec "Yes, run it" en premier. Seul un "Yes, run it" explicite lance la tâche — la confirmation n'est jamais prise par défaut.
6. **Résultat.** La tâche s'exécute et le résultat est enregistré sous `artifacts/<YYYY-MM-DD>-<topic>/`, puis passe par une passe d'acceptation indépendante (jusqu'à 3 tours de reprise).

## Ce que vous obtenez

- le journal des questions et des réponses (question, "if otherwise", option recommandée, réponse, statut) ;
- le prompt assemblé avec ses hypothèses explicites ;
- la liste des valeurs avec une source pour chaque nombre ;
- les valeurs par défaut retenues pour les questions sans réponse ;
- le résultat de la tâche avec "What was verified and what was not" (ce qui a été vérifié et ce qui ne l'a pas été).

## Langue

La skill répond dans la langue de votre prompt. Si vous nommez une langue explicitement ("answer in German"), elle bascule dans cette langue. Les enregistrements internes (journal, libellés de sections fixes) restent en anglais.

## Limites

- jusqu'à 10 questions par exécution ; plafonds par appel : Hermes 5, Claude Code et ZCode 4, Codex 3 (les options y sont obligatoires, 2–3), OpenClaw 3 (2–4) ; jusqu'à 4 options explicites par question ;
- jusqu'à 3 tours d'acceptation, puis un humain décide ;
- la confirmation n'est jamais prise par défaut.

## Quand les questions sont ignorées

Si les 4 critères sont déjà couverts, il n'y a pas de questions — la skill demande la confirmation tout de suite, puis exécute la tâche.
