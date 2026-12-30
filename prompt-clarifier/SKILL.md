---
name: prompt-clarifier
description: "Check a draft prompt before an agent runs it: 4 criteria, clarifying questions, assumptions, confirmation. Use when the person says 'clarify this prompt', 'check my prompt', 'turn this into an agent task', «уточни задачу», «проверь мой промпт», «уточни промпт», or /prompt-clarifier."
when_to_use: "Trigger phrases: 'check my prompt', 'clarify this prompt', 'clarify my prompt', 'clarify the task', 'clarify it', 'improve this prompt', 'refine this prompt', 'turn this into an agent task', 'write a task for an agent', 'help me think this through', 'is my prompt clear?', 'did I phrase this task right?'; Deutsch: «prüfe meinen Prompt», «kläre diese Aufgabe», «formuliere das für einen Agenten»; Français: «vérifie mon prompt», «clarifie cette demande», «formule ça pour un agent»; Español: «revisa mi prompt», «aclara esta tarea», «formula esto para un agente»; Italiano: «controlla il mio prompt», «chiarisci questa richiesta», «formula questo per un agente»; Русский: «уточни», «уточни задачу», «подумай как», «проверь мой промпт», «уточни промпт», «сформулируй задачу для агента», «правильно ли я поставил задачу». Not for: a complete request the person just wants executed."
version: "0.9.1"
author: "stasu"
license: "Apache-2.0"
metadata:
  hermes:
    tags: [prompts, clarification, agents, clarify]
---

# Prompt check and clarification

Takes a draft prompt for an agent, checks it against 4 criteria, asks clarifying questions through the harness ask tool (Hermes `clarify`; Claude Code and ZCode `AskUserQuestion`; Codex `request_user_input`; DeepSeek Harness `ask_user_question`; OpenCode `question`; OpenClaw, Copilot CLI and Gemini CLI `ask_user`; Cline, Kilo Code and Roo Code `ask_followup_question`; a text block when the harness has none), assembles the refined prompt, lists the assumptions it made, and - after confirmation - runs the task itself. The same skill runs in every harness listed in [references/harnesses.md](references/harnesses.md): detect your harness there and keep to its row.

## When to Use

Call it when the person says (or in any equivalent wording):

- English: 'check my prompt', 'clarify this prompt', 'clarify my prompt', 'clarify the task', 'clarify it', 'improve this prompt', 'refine this prompt', 'turn this into an agent task', 'write a task for an agent', 'help me think this through', 'is my prompt clear?', 'did I phrase this task right?'
- Deutsch: «prüfe meinen Prompt», «kläre diese Aufgabe», «formuliere das für einen Agenten», «ist meine Aufgabe richtig gestellt?»
- Français: «vérifie mon prompt», «clarifie cette demande», «formule ça pour un agent», «ma demande est-elle bien posée ?»
- Español: «revisa mi prompt», «aclara esta tarea», «formula esto para un agente», «¿está bien planteada mi tarea?»
- Italiano: «controlla il mio prompt», «chiarisci questa richiesta», «formula questo per un agente», «la mia richiesta è formulata bene?»
- Русский: «уточни», «уточни задачу», «подумай как», «проверь мой промпт», «уточни промпт», «сформулируй задачу для агента», «сформулируй это для агента», «правильно ли я поставил задачу»
- or the command: `/prompt-clarifier` (Codex CLI, ZCode and OpenClaw: `$prompt-clarifier`; OpenClaw also: `/skill prompt-clarifier`)

Do not call it when all 4 criteria are already covered and the person just wants the task done, or when they need an answer rather than a prompt.

## Language

Work internally in English: analysis, reasoning, internal notes, checklists, file names, journal entries and the fixed structural labels of the handover (`Assumptions`, `Values`, `Taken by default`, `Questions and answers`, `What was verified and what was not`, `Sources`, `Appendix`, `## Task`) stay in English exactly as written here.

Speak to the person in the language of their original prompt: a Russian prompt gets a Russian answer, an English prompt gets an English one; a mixed prompt follows the dominant language. When the person explicitly names the language they want ("answer in German", "write in Russian"), use that language instead. Everything the person reads - the questions, the assembled prompt, the assumptions, the result - is written in that language. Never translate the person's terms into another language inside the prompt they will use.

## Folders

- Skill files: `${HERMES_SKILL_DIR}` in Hermes or `${CLAUDE_SKILL_DIR}` in Claude Code, `{baseDir}` in OpenClaw; other harnesses substitute no folder variable - then this is the folder holding this SKILL.md. Take whichever line resolved to a path; the relative links below resolve from it.
- Harness ports: [references/harnesses.md](references/harnesses.md) - the ask tool, delegation, result mapping, caps and install folders of each harness.
- Data folder: `[data folder]` - the folder that holds `sources/inputs/`, `artifacts/` and `runs/journal.md`.
- Task result (stage 7): `artifacts/<YYYY-MM-DD>-<topic>/`, supporting files (mockups, screenshots, exports) in the same folder. The assembled package for the checks is `package.md` in that folder (rule 41).
- Calendar: [scripts/calendar.py](scripts/calendar.py) prints the day count, the weekdays of both ends and the Monday-based blocks with their last day, plus an `--equal N` alternative - run it before any grid or boundary sentence instead of doing weekday arithmetic (rules 33, 43).
- Zecaro domain dossier (drafts about the Zecaro JTBD kit or its install-kit): [references/zecaro-project.md](references/zecaro-project.md) - project layout, install-kit flags and behaviour, manifest profiles, corpus gaps; verify mutable figures against the files.
- Knowledge base: none.

## Harness ports

The stages, the 63 rules and the acceptance rules are the same in every harness; only the ports differ. Detect the harness from the tools you actually have and use its row everywhere below. Full details - field names, caps, result shapes, pitfalls: [references/harnesses.md](references/harnesses.md).

| Harness | Ask tool | Questions per call | Delegate (continue) | Invoke |
|---|---|---|---|---|
| Hermes | `clarify` | 1-5; max 4 choices; "(Recommended)" printed on the first; "Other" added | `delegate_task` (`continue` by `subagent_id`; `output_schema`) | `/prompt-clarifier` |
| Claude Code | `AskUserQuestion` | 1-4; 2-4 options; "(Recommended)" inside the first label; header max 12 | Task subagent (no continue) | `/prompt-clarifier` |
| Codex CLI | `request_user_input` | 1-3; 2-3 non-empty options; "(Recommended)" in the first label; modes only | `spawn_agent`, then `send_input` / `wait` / `resume_agent` | `$prompt-clarifier` or `/skills` |
| DeepSeek Harness | `ask_user_question` | records: `id`, `header`, `options`, `multi_select`; "(Recommended)" in the first label | `subagent`, then `send_message` / `wait_agent` | command catalog |
| ZCode | `AskUserQuestion` | 1-4; `multiSelect`; "(Recommended)" in the first label; auto-closes after 5 min | subagent (no nesting, no continue) | `$prompt-clarifier` or the `/` menu |
| OpenCode | `question` | `header`, `prompt`, `choices`, `multiple` | `subagent` by sessionID (continue) | `/` or the skill tool |
| OpenClaw | `ask_user` | 1-3; 2-4 options; `header` max 12; "(Recommended)" in the first label; `no_answer` = skipped | `sessions_spawn`, then `sessions_send` (resume) / `sessions_yield` | `/prompt-clarifier` or `/skill prompt-clarifier` |
| Copilot CLI | `ask_user` | answers, free text included | `task` / `write_agent` | `/prompt-clarifier` |
| Gemini CLI / Antigravity | `ask_user` (Antigravity: not documented - verify) | `question`, `header`, `type`, `options` | subagent | `/prompt-clarifier` |
| Cline / Kilo / Roo | `ask_followup_question` | one question + 2-4 suggestions | `new_task` (no continue) | `/` menu |
| none of the above | text block (rule 13) | up to 5 numbered options | do it yourself; state "not delegated" | paste this body |

- A row is a tool name, not a promise: if the named tool is not in your tool list (a disabled tool, a subagent without it, an unknown harness), fall back to the text block from rule 13 and say so.
- Harness caps override the default numbers: one call carries at most the harness per-call cap; the run limit stays 10 questions in at most two calls.
- Where the harness expects the recommendation marker inside the option label (Claude Code, Codex, ZCode, DeepSeek Harness, OpenCode, OpenClaw), append "(Recommended)" to the first option label; Hermes prints it itself, so the option texts stay clean there.
- The skill folder: `${HERMES_SKILL_DIR}` in Hermes, `${CLAUDE_SKILL_DIR}` in Claude Code or `{baseDir}` in OpenClaw; no other harness substitutes a folder variable - use the folder holding this `SKILL.md` and the relative links from it.

## Before you start

1. Read [harnesses](references/harnesses.md), [rules](references/rules.md) and [samples](references/samples.md) in full and work by them at every stage. Read the latest entries in `runs/journal.md`.

2. Before a run, collect the feedback from `runs/journal.md` and write one line into it: how many runs there were, how many were accepted without edits, what the average rework count is. No runs yet - write «first run». There are no external figures: the journal is the only source. The line goes into its own block, `## YYYY-MM-DD feedback` with the fields "Runs", "Accepted without edits", "Average reworks" and the report it came from - never inside a run entry: the run entry keeps its fixed field list, and a block mixed into it breaks the journal shape the regular review parses.

Treat every new input as new. Earlier results in `artifacts/` are not an answer to a new input - they may only be used as a sample.

New inputs for scheduled runs: none - the skill does not run on a schedule; the input is the prompt text or the file path named in the person's request.

## Stages

1. Check the prompt against 4 criteria.
2. Decide: usable / not usable.
3. Clarifying questions through the harness ask tool: at most the harness per-call cap (Hermes 5, Claude Code 4, Codex 3, ZCode 4, OpenClaw 3), at most 10 total, after checking that the recommended (first) options are jointly satisfiable (rule 22). The analysis agent returns structured fields - id, header, group, question, why, if_otherwise, choices/open - and the orchestrator renders each on its own line; the question text never merges the fields into one paragraph. The ask question is plain text in the desktop card (whitespace pre-wrap, no Markdown): never put **, *, backticks or Markdown lists inside `question`; the group or header label is a plain first line, and real newlines separate the fields. Each question has up to 4 explicit choices with the recommended one first, or is open-ended (Codex: 2-3 non-empty options required, OpenClaw: 2-4; there an open-ended question goes as plain text). A question about a timeframe or a date offers calendar dates computed from the run date with a tool, labelled "computed", and its "if otherwise" line uses the same dates or qualitative wording — never bare durations in either place (rule 36). A second card carries the remaining questions rebuilt against the answers already received (rule 32). An option that removes a requirement the draft states names that requirement and the specific capability it costs (rule 48). If no ask tool is available, print the grouped numbered list from rule 13.
4. Assemble the refined prompt: continue the analysis agent with the person's answers verbatim, one per question - continue where the harness can (Hermes `delegate_task` action `continue` on the same `subagent_id`; Codex `send_input` / `followup_task`; DeepSeek Harness `send_message`; OpenCode `subagent` with the same sessionID; OpenClaw `sessions_send` with `mode: "resume"`; see [references/harnesses.md](references/harnesses.md)), otherwise start a new assembly agent with the full brief; it returns the prompt and the defaults list. A reply that corrects answers defaulted on timeout is stage-4 input, not the stage-6 yes: rebuild, then ask the confirmation again (rule 49). Every numbered step of the draft gets a named place in the output (rule 46), and the package is self-contained: a draft the executor will not receive is appended verbatim as "Appendix" and referenced from inside the file (rule 9). The defaults are part of the handover block: they travel with the prompt under "Assumptions", and a default that shapes content must not be written into the task text as a requirement (rules 27-28, 31). If the agent cannot be continued, use a new assembly agent and state the substitution.
5. Collect every technical value (API levels, versions, sizes, limits, timeouts) and source each one. A behavior claim about a vendor option quotes the control label and its help sentence, not the option name (rule 50).
6. Check the technical values: every value traces to an exact specification or sits in the defaults list.
7. Re-check against the 4 criteria.
8. Hand over: prompt, assumptions, and an ask-tool confirmation (one question: "Yes, run it" first; text if no ask tool is available). The refined task travels in the same message that carries the card: the prompt with assumptions printed in full, or - when it does not fit one screen (about 40 lines, estimate) - 3-5 lines of essence plus the path to `prompt.md`. The card text itself names what runs and repeats that path.
9. Run the task after the go-ahead.

Stage map: [stages](references/stages.md) - each stage has its input, output, executor, its own acceptance and its on-failure rule; at most 3 rounds per stage, then the person decides. The orchestrator is this chat: it runs the stages and their acceptance in order and hands each to a separate agent; a delegated agent never spawns other agents.

Stage 2: the prompt is usable only when all 4 criteria are covered. Any uncovered one means not usable.

Stage 7 with a missing subject (rule 14): if the person is silent you cannot ask, so deliver the reduced result - and list explicitly what was **not** verified: build, run, embedding into a real screen. "Component delivered" must never read as "feature done". Ask the person only when the result is meaningless without their decision.

Stage 7 on a change to a tool that ships its own instructions (an install kit, a CLI, a skill, a runbook): after implementing, exercise its documented short-prompt route with a fresh agent that receives only the user-style prompt and follows the kit's agent instruction, and grep the human docs (README, INSTALL, USAGE, HOW-IT-WORKS, the agent instruction) for the changed flags, paths and counts; every instruction gap found is fixed in the same task and the route is re-run (rule 63).

Details, inputs, outputs and checks: [stages](references/stages.md).

## Questions through the harness ask tool

Ask through the harness ask tool from the Harness ports table, not as a printed block. The analysis agent cannot call the ask tool; it returns the questions as records, and the orchestrator sends them. If no ask tool is available - or the harness names one that is not in your tool list - print the grouped numbered list from rule 13.

- The card's timeout depends on the harness: Hermes `agent.clarify_timeout` in the active profile's config.yaml (seconds; 0 or less = wait indefinitely; default 90; a legacy `clarify.timeout` key overrides it when set) - to keep a card open for a slow person run `hermes config set agent.clarify_timeout 0` (or a larger number) and check with `hermes config get agent.clarify_timeout`; `hermes -p <profile> config get agent.clarify_timeout` reads a role profile's value. Claude Code closes the card after about 60 s; ZCode auto-closes after 5 minutes by default unless its setting is turned off; Codex blocks only in Plan mode and is non-blocking otherwise; DeepSeek Harness is blocking by default and closes on its timed mode; OpenCode depends on the client; OpenClaw waits 900 s by default (`timeoutSeconds`, 30-3600) and returns `no_answer` on expiry or cancel. Details: [references/harnesses.md](references/harnesses.md).
- One call carries at most the harness per-call cap (Hermes 5, Claude Code 4, Codex 3, ZCode 4, OpenClaw 3; DeepSeek Harness and OpenCode set no documented cap; the text block is one batch); a run uses at most two calls (10 questions). An answered first card may be followed by a second one carrying the rest of the high-impact questions, rebuilt against the answers already given (rule 32). A card closed with locked answers is not «with no answers»: those answers stay as answers, only the unanswered questions take the first choice, and card 2 is still built from `gaps_summary` against them - drop what the answers settle and rewrite an option whose premise they voided. When the first card closes with no answers, the person is away: default the rest and do not open a second card for lower-impact questions - in that case only an open-ended question with no default justifies it.
- Each question: structured fields - group, full sentence, "why I ask", "if otherwise" - rendered on separate lines. Where the harness has a header field (Claude Code, Codex, ZCode, OpenCode, DeepSeek Harness, OpenClaw) the header goes there in at most 12 characters - the group name shortened when needed (e.g. "What we rely on" → "Rely on").
- 1-4 explicit choices, the recommended one first. Hermes labels the first choice "(Recommended)" and adds "Other" itself; Claude Code, Codex, ZCode, DeepSeek Harness, OpenCode and OpenClaw expect the marker inside the label (append "(Recommended)" to the first option) and add "Other" themselves; Codex requires 2-3 non-empty options and OpenClaw 2-4 for every question. Never add an "own answer" choice.
- A recommendation marker the analysis agent leaves inside an option text ("… — recommended") is stripped before the ask call and before quoting the option as "answer N": in Hermes the tool labels the first choice itself, and a timed-out option is pasted into the prompt verbatim, marker included; in harnesses that want the marker in the label, append "(Recommended)" once to the clean first option (rule 53).
- A count of variants, items or volume inside an option or its "if otherwise" ("3 options", "7–10 ideas") is an unsourced number under rule 30: write the trade-off qualitatively; a count is allowed only when the input or an answer carries it (rule 56).
- No invented sums, rates or dates in choices or "if otherwise": qualitative wording, or a number quoted from the input or an earlier answer (rule 35). An "(estimate)" marker does not legalize an invented amount.
- No clear-cut options: omit `choices` / `options` and ask open-ended; put the recommendation in the question text. Prefer closed choices wherever the answer can be enumerated: an open-ended question has no default on timeout, so it forces a follow-up that costs the same question budget - phrase a free-text fact as a few concrete archetypes plus Other instead. Codex and OpenClaw are the exception: every question there needs non-empty options, so an open-ended question goes as plain text.
- At most one decision per question. Use the multi-select field only when the decision has several parts chosen together (`multi_select` in Hermes and DeepSeek Harness; `multiSelect` in Claude Code, Codex, ZCode and OpenClaw; `multiple` in OpenCode); name the recommended set in the question text - a skipped multi-select defaults to that set.
- The analysis agent returns records as structured fields: `id`, `header`, `group`, `question`, `why`, `if_otherwise`, `choices` (recommended first) or `open: true`. It must not pre-format them into one string. The orchestrator renders each field on its own line inside the ask question text - group or header, question, "Why I ask", "If otherwise" - and passes `choices` / `options` as they are. Collapsing the fields into one line is forbidden.
- The schema's `question` field is the sentence alone; `if_otherwise` holds the consequence. Do not tell the analysis agent to write "If otherwise: …" inside `question` - the orchestrator prints `if_otherwise` as its own line and the embedded copy shows the consequence twice. If a returned `question` still ends with a "If otherwise: …" tail, split on that marker and print the `if_otherwise` field once instead of duplicating it.
- Do not repeat the questions as a text block after the call. Show the answers and the defaults instead.

Handle the result as one of five statuses (the per-harness result shapes are in [references/harnesses.md](references/harnesses.md)):
- `answered` - use the answer verbatim (`user_response` in Hermes; the chosen option or the free text typed under "Other" elsewhere).
- `skipped` / `unanswered` - take the first (recommended) choice and write it into "taken by default"; an open-ended question has no default, so ask one follow-up or stop; the follow-up is the same decision, not a new question, so it does not consume an extra slot of the 10-question budget. **Exception: the stage-6 confirmation is never defaulted** — only an explicit "Yes, run it" starts stage 7; skipped, unanswered, timed_out, auto-closed, `no_answer` (OpenClaw) or cancelled means no run.
- `cancelled` - stop and ask what to change; do not default the whole batch (OpenCode: a dismissed question form is cancelled).
- `timed_out` - keep the locked answers, default the rest to the first choice and say which ones were defaulted. A harness may close the card without saying "timeout": Claude Code after about 60 s, ZCode after 5 minutes (auto-close, empty answers), Codex outside Plan mode (non-blocking: wait for the answer; no answer means skipped), DeepSeek Harness in timed mode, OpenClaw (`no_answer` on expiry or cancel). A card closed with no answer counts as timed_out with no answers: default the rest (rule 8).
- `undelivered` - stop: there is no chat surface to ask in. If the harness has no ask tool at all, use the text block instead.
- The final confirmation is one ask-tool question: "Run it?" with "Yes, run it" first and "No, changes needed" second. Run only on an explicit "Yes, run it". A skipped, unanswered, timed-out, auto-closed or cancelled confirmation is not consent: do not default it, ask again or stop.

## Analysis and re-check go to separate agents

Stages 1, 3 and 4 (check against the 4 criteria, formulate the questions, assemble after the answers) are done by a **separate agent**, not by the one that will run the task. Stage 5 (re-check of the assembled prompt) is done by **another separate agent** - not the assembler and not the analyst. This way the assembler never grades its own work.

What the analysis agent gets:
1. The draft prompt, verbatim.
2. The facts already gathered (files, exports, context) - as a list with paths.
3. The 4 criteria, the [harnesses](references/harnesses.md) port row, the [rules](references/rules.md) and the question format for the current harness (the ask tool's field names and caps from `references/harnesses.md`): 1-4 explicit choices, recommended first, open-ended only when the answer cannot be enumerated - or the text fallback; group/header, full sentence, "why I ask", "if otherwise".

Gather those facts before dispatching: list the working directory (empty is a fact too), grep the neighbouring project folders for the draft's key terms (the method name, the product name) and take the figures from the latest `runs/review-*.md`. The analysis agent keeps no memory of this chat: its `derivable` bucket can only hold what you hand it with a path or an origin.

What it must not get: your guesses about what the person meant, and ready-made answer options. Tell it which ask tool is available (or that none is): with an ask tool, at most 4 explicit choices; with the text fallback, 5.

What it returns: the map across the 4 criteria and the questions as structured records in the rule 13 format (id, header, group, question, why, if_otherwise, choices/open); the orchestrator renders and sends them through the ask tool. Its work is accepted per the Acceptance section below.

Pass the output schema from [templates/analysis-questions.schema.json](templates/analysis-questions.schema.json) in the delegation: in Hermes as the `output_schema` parameter (enforced by the harness); in every other harness paste the schema into the brief, require one JSON object in the reply and check its fields and required keys in the orchestrator (a non-conforming reply goes back). It splits stated / derivable / gaps, forces one record per question with separate fields (rule 26) and requires a `recommended_set_check` (rule 22). A free-prose return merges the fields and comes back as one dense card line; the schema makes that impossible.

Stages 1, 3 and 4 travel as one thread so context is not lost: the agent checks, formulates the questions, then receives the answers verbatim and assembles the prompt.

Stage 5 travels as a separate task. Its agent gets: the assembled prompt, the person's answers verbatim - the answer text from the ask tool (`user_response` in Hermes), not a retelling (rule 23) - the 4 criteria and the rules. It does not get: explanations of why the prompt was assembled that way, or earlier run results.

Stages 4b and 5 can travel as two parallel tasks in one call: the values check and the criteria re-check do not read each other's output.

Stage 4 writes the assembled package to `package.md` in the run folder; the 4b and 5 briefs carry that path with the input and the answers verbatim - never a pasted or paraphrased copy (rule 41). A fix round goes back to the assembler as a numbered defect list with the exact replacement wording (rule 42). Before the deliverables, the prompt names who acts: the executor prepares what it can, the person runs the ads, the calls and the demos (rule 40). When the round cap is reached and only one-line factual fixes remain, apply them yourself, list them in "What was verified" as fixes made outside the assembler, and re-run only the check the fix touched (rule 45).

A run needs two separate agents: one analyses and asks, the other checks what was assembled.

A continuation or subagent call that comes back `interrupted` or times out is not a verdict: the partial text is the agent's earlier answer, not a re-check of the changed file. Re-run the check with a fresh agent and name the interruption in "What was verified" (rule 39).

If no separate agent is available or delegation fails, do the work yourself and state it in the output - "analysis not delegated" or "re-check not delegated" - with the reason. Silent substitution is forbidden.

### How to state it
The delegation status goes in a separate block **at the top of the output**, before the check - never at the end and never in passing. Three lines:

```
Analysis: separate agent / not delegated (reason)
Re-check: separate agent / not delegated (reason)
Acceptance: separate agent / not independent (reason)
```

A normal case worth naming: the skill is itself running inside a delegated agent, which cannot spawn other agents. That is not an environment failure - write it as the reason and carry on.

## Acceptance

After a run, a separate agent receives only the input, the result and the [acceptance rules](references/acceptance.md) - no explanations from the executor. Verdict: accepted, rework (where and which rule) or needs the person. No more than 3 rounds. After the last round, or on the same violation twice in a row, stop and message the person in this chat using the format from the acceptance rules. If no separate agent is available, hand the person a line for a clean session (in Hermes CLI `/bg <line>`; in other harnesses a new chat or session) or a new chat; if that is impossible too, check it yourself and write "acceptance not independent".

When the confirmation was not given and stage 7 did not start, the handover block is still the result: the acceptor checks the prompt, the log and the defaults and returns «needs the person»; the absent task result is not a defect of the handover.

Run that acceptance pass on `prompt.md` at the handover, before the confirmation card (rule 54): the acceptor gets the input, the handover file and [acceptance rules](references/acceptance.md); while the yes has not been given, "needs the person" with no violations is the expected verdict and the three-line block names the round - never "Acceptance: not run".

When the acceptance pass runs later - after the yes and the execution - patch `prompt.md` first: the header records Confirmation: "Yes, run it" (ask tool, date, outcome submitted) and the footer carries the execution result (path, sections, counts) and each acceptance round; a file that still says the task was not executed, or carries no yes, fails the check even though both exist in the chat (rule 55). The same pass replaces the package's own "Verified and not verified" block above "## Task" - it also says "the task has not been executed" - and makes every footer scenario note match what the run folders hold on disk. A requirement "a link and a date for every figure" covers every section that quotes figures - the output format gives the summary and answer blocks their own "Sources" block (rule 57).

## What the output contains

Before the result: the delegation block; the "Questions and answers" log (question, its "if otherwise" line, recommended choice, answer, status); the assembled prompt; "Assumptions"; "Values"; "Taken by default"; the confirmation answer. The confirmation message itself carries the task: the prompt with assumptions, or its essence plus the path to `prompt.md`. Then the result.

Save the whole handover block as one `prompt.md` in `artifacts/<YYYY-MM-DD>-<topic>/`, including the "Questions and answers" log and the "What was verified and what was not" section. The acceptor reads the file, not this chat; a handover that exists only in the chat cannot be accepted.

Build `prompt.md` from the checked package without retyping it: `cp package.md prompt.md`, then `patch` in the header (title, the three-line delegation block, "Questions and answers", "Taken by default") before the first "## Task", and the "## What was verified and what was not (orchestrator)" footer after the appendix. In Hermes, turns that begin with a delegation result are unattended: script and heredoc calls (python -c / heredoc, execute_code) may be refused by the approval policy there - write new files with write_file and edit with cp + patch instead (or set approvals.unattended_mode: approve). In other harnesses the same build works with their file tools; their sandbox or approval rules may ask for permission - keep the journal append-only and write files directly (rule 52).

## Person's reply

When the person replies to a not-accepted result ("confirm" or "rework: how" - in the person's language, e.g. «подтверждаю» or «переделываем: как»), find the last run in `runs/journal.md` with status "needs the person", carry out their decision and append a journal entry.

When the run is accepted and executed and the person sends a follow-up change to the result (a one-line request such as "integrate … into …"), do not reopen the stages and do not re-run the skill: edit the delivered file in place with `patch`, copy the updated file into `artifacts/<YYYY-MM-DD>-<topic>/`, fix the counts quoted in the "What was verified" line of `prompt.md` if they changed, and append a `Addendum DD.MM.YYYY` line to `runs/journal.md`. The accepted handover text stays as it was apart from that line. Ask one short ask-tool question about the scope (2 questions, recommended first, defaulted on timeout) only when the request leaves a real choice; a follow-up that states the rule itself ("check that … exists", "within every project there must be …") is executed directly.

Check coverage before adding: grep the delivered document for the requirement's key terms, name what already covers it (often only part - returns existed at gate level but no role-level rule) and what does not; then append a new numbered section instead of rewriting old ones. When a section is added, update the document's own reading guide (the "How to read the regulation" bullet list) and any enumerating intro so the section list stays complete, add a cross-reference from the paragraph that states the rule (e.g. the stage-scheme intro), and if the new term collides with an existing one (a project knowledge base versus the product knowledge base the support role keeps), add a one-line note that separates them. Repeat follow-ups follow the same path.

## Budget and authority

- Per result: no money price; a run on DeepSeek costs about $0.0065 at peak by DeepSeek prices as of 2026-11-25; with thinking mode assume x2-3. Limit per run: $0.10 (estimate; measured max $0.10, average $0.051 over 16 runs on 22-29.11.2026). On another model or harness report cost only when the harness reports it, and mark it "estimate" (rule 15). Keep the context prefix stable for cache hits and run outside DeepSeek peak windows when possible. Exceeding the build budget - stop and ask.
- Keys are managed by the harness, not by this skill (Hermes: `hermes auth` with `DEEPSEEK_API_KEY`; Claude Code: its login or `ANTHROPIC_API_KEY`; Codex: `codex login` or `OPENAI_API_KEY`; DeepSeek Harness and ZCode: their sign-in). Never read or print their values.
- People's data: only anonymised, may go to a cloud model.
- Forbidden without an explicit yes: publishing, sending to people, deleting, paying, installing software and connections, creating schedules, changing shell settings.
- Allowed without asking: reading the skill's data folder, writing results to `artifacts/` and entries to `runs/journal.md`.

## Journal

Every run is an entry appended to `runs/journal.md`; never edit earlier entries. The format is strictly:

    ## YYYY-MM-DD HH:MM run
    Skill version:
    Input:
    Result:
    Delegation: analysis - separate agent / not delegated (reason); re-check - ...; acceptance - ...
    Acceptance: accepted / rework / needs the person, round N of 3 / not run (reason)
    Per stage: stage - cost, person's edits
    Person's edits: none / which
    Total cost: ; time:

Field labels stay in English so all runs read the same; write the values in English too - the journal is the skill's own record.

Append with an append-only write. Never add a block with a find-and-replace against the journal's last line: the edit rewrites the surrounding block and normalizes line endings across the whole file, so a one-block addition lands as a whole-file diff and buries the change. Read the last entries first (paged reads are fine for reading), then append.

Append from Python in append mode with `newline=''` and write the block as a leading `\n` plus `\n`-separated lines: the file mixes CRLF (older entries) and LF (recent ones), and a text-mode append on Windows turns every `\n` into `\r\n`. For the feedback block take the figures from the latest `runs/review-*.md` and add the runs since it by counting the `## ... run` headings; older single-line `Feedback:` blocks stay untouched - add a new `## YYYY-MM-DD feedback` block with the three named fields.

## Regular review

Weekly, Monday 2:00 (UTC+0), by a separate agent on the strongest model, where the harness can schedule it (Hermes cron; a scheduled task or an external cron elsewhere; otherwise started by the person). Every pass produces its own report:

1. Figures for the period against the previous period and the baseline from step 2: rework count per task (target ≤2), share of results accepted without edits, number of runs, run time and cost (estimate). Source - `runs/journal.md` and `artifacts/`.
2. Best and worst runs, what differs between them, hypotheses for the causes.
3. What appeared on the market: ready-made skills and repositories, new model versions, new integrations, cheaper prices.
4. At most 3 changes, the ones that move the figures most. Every change carries evidence: who adopted it, what happened, which measurements. No evidence - deep research or a "not proven" mark.

No run history for the period - the review is skipped. Worse than the baseline - propose returning a stage to the person.

The report goes to `runs/review-<YYYY-MM-DD>.md` and to the person in this chat. The skill does not change itself on the report: the person decides.
