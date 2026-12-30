# How it works

## Stages

| # | Stage | What comes out |
|---|---|---|
| 1 | Check | a map across 4 criteria: unambiguity, completeness, input data, expected result |
| 2 | Usable / not usable | "usable, no questions" or a gaps list |
| 3 | Questions | ask-tool card(s): up to the harness per-call cap (Hermes 5, Claude Code/ZCode 4, Codex 3, OpenClaw 3), structured fields rendered on separate lines |
| 4 | Assembly | `package.md` in the run folder: the refined prompt and the "Assumptions" block |
| 4a | Values | every technical and content value with its source |
| 4b | Values check | verdict per value: sourced, default, contradicts its source, no source |
| 5 | Re-check | "usable" or new questions |
| 6 | Handover | the prompt, assumptions and an explicit "Yes, run it" |
| 7 | Execution | the task result in `artifacts/<YYYY-MM-DD>-<topic>/` |

## Separate agents

- **Analysis** (stages 1, 3, 4) is done by a separate agent with a clean context; the orchestrator only renders its questions and relays the answers verbatim. The analysis agent is continued with the answers where the harness can continue an agent (Hermes `delegate_task` continue, Codex `send_input`, DeepSeek Harness `send_message`, OpenCode `subagent` sessionID, OpenClaw `sessions_send`); in Claude Code, ZCode, Cursor and Copilot CLI a new assembly agent gets the full brief and the substitution is stated.
- **Re-check** (stage 5) goes to another separate agent, never to the assembler.
- **Acceptance** is a third agent that gets only the input, the result and the acceptance rules.
- If a separate agent is unavailable, the skill does the work itself and states it in the output ("analysis not delegated", "re-check not delegated").

## Files of the skill

| File | What it holds |
|---|---|
| `SKILL.md` | the instruction for the agent: stages, question rules, handover, journal |
| `references/rules.md` | 63 numbered rules with causes, checks and sources |
| `references/stages.md` | the stage map: inputs, outputs, executors, acceptance, on-failure rules |
| `references/acceptance.md` | the acceptance rules for the independent acceptor |
| `references/samples.md` | techniques borrowed from open projects and why they work |
| `references/harnesses.md` | the ports of each harness: ask tools, delegation, result mapping, caps, install folders |
| `references/zecaro-project.md` | an example domain dossier for one project family |
| `templates/analysis-questions.schema.json` | the output schema of the analysis agent |
| `scripts/calendar.py` | the date and calendar blocks helper |

## Journal and regular review

Every run appends an entry to `runs/journal.md` in a fixed format (skill version, input, result, delegation, acceptance, per-stage cost, person's edits, total cost, time). A weekly review reads the journal and `artifacts/` and writes a report to `runs/review-<YYYY-MM-DD>.md` with figures, best and worst runs, market news and at most 3 evidence-backed changes.

## Budget

A run costs about $0.0065 at peak by DeepSeek prices as of 2026-11-25; with thinking mode assume x2–3. The limit per run is $0.10 (estimate; measured max $0.10, average $0.051 over 16 runs). Keys are managed by the harness (Hermes `hermes auth`; Claude Code login or `ANTHROPIC_API_KEY`; Codex login or `OPENAI_API_KEY`; DeepSeek Harness and ZCode sign-in; OpenClaw provider keys in its config) and are never printed. Cost is reported only when the harness reports it; otherwise it is marked an estimate.

## Rules and honesty

The full rulebook is `references/rules.md`; the acceptance rules are `references/acceptance.md`. When delegation fails or a subject is missing, the skill says so in the output instead of silently substituting.
