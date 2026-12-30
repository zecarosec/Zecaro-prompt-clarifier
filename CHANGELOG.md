# Changelog

All notable changes to Zecaro prompt clarifier are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [0.10.0] — 2026-12-30

### Removed

- Money cost accounting: the budget paragraph in `SKILL.md` (DeepSeek $0.0065/run, the $0.10
  limit, cache/off-peak note), the journal fields `Per stage: … cost` and `Total cost:`, the cost
  figure in the weekly review, the `money cap` phrase in `acceptance.md`, and the `## Budget`
  section of `docs/HOW-IT-WORKS.md` (six languages; the section is renamed `Keys` and keeps only the
  harness-managed keys note).

### Changed

- Rule 15: instead of "mark the cost estimate" it forbids money figures: the skill does not track
  spend; the journal records time, not money.
- `SKILL.md`: section `Budget and authority` renamed `Authority`.

## [0.9.3] — 2026-12-30

### Changed

- Product name: `Zecaro prompt clarifier` in the README, INSTALL, USAGE and AGENT-INSTALL docs (six
  languages), `NOTICE`, `THIRD-PARTY-NOTICES.md`, this file's header, the reference headers, the
  acceptance message template, the calendar helper docstring, the schema description and the
  installer help text; headings use the Title Case form `Zecaro Prompt Clarifier`. Technical
  identifiers stay: skill `name: prompt-clarifier`, the `prompt-clarifier/` folder,
  `/prompt-clarifier` commands, install paths, `prompt-clarifier-data` and the repository slug.

## [0.9.2] — 2026-12-30

### Removed

- `references/zecaro-project.md` (the project-specific domain dossier) and its pointers in
  `SKILL.md` and `docs/HOW-IT-WORKS.md`: the public package carries no project-specific data.

### Changed

- Author and copyright: `Stanislav Pilipenko` in `SKILL.md` and `NOTICE` (was the `stasu` handle).
- `references/acceptance.md`: the example in "What is not a violation" uses a neutral
  `<home>/...` path instead of a Windows user path.
- `CHANGELOG.md`: the relative link to `stages.md` in the 0.7.8 note points to the real file.
- CI: `workflow_dispatch` added so the checks can be re-run by hand.

## [0.9.1] — 2026-12-30

### Added

- OpenClaw harness port: `ask_user` (1-3 questions per call, 2-4 options, `header` cut to 12
  characters, "(Recommended)" in the first label, `no_answer` on expiry or cancel = skipped),
  `sessions_spawn` with `sessions_send` (`mode: "resume"`) and `sessions_yield`, skill folders
  `<state-dir>/skills` (`~/.openclaw/skills`) and `<workspace>/skills`, `{baseDir}` for the skill
  folder, invoke `/prompt-clarifier`, `/skill prompt-clarifier` or `$prompt-clarifier`.
- Installer targets `--openclaw` / `-Openclaw` (`$OPENCLAW_STATE_DIR/skills` or `~/.openclaw/skills`);
  `--agents` / `-Agents` now also covers OpenClaw with its default state dir.

### Changed

- `SKILL.md`, `references/rules.md`, `references/stages.md`, `references/acceptance.md`,
  `references/samples.md`, `references/harnesses.md` and `templates/analysis-questions.schema.json`
  name OpenClaw next to the other harnesses; docs (README, INSTALL, USAGE, HOW-IT-WORKS,
  AGENT-INSTALL) in six languages updated for OpenClaw.

## [0.9.0] — 2026-12-29

### Added

- Harness ports: the skill now runs in other Agent Skills harnesses next to Hermes Agent and
  Claude Code — Codex CLI, DeepSeek Harness (dsh), ZCode (Z.ai), OpenCode, Cursor, GitHub Copilot CLI,
  Gemini CLI, Antigravity, Cline/Kilo Code/Roo Code. New reference `references/harnesses.md`:
  ask tools, field names, per-call caps, result mapping (answered / skipped / cancelled / timed_out /
  undelivered), delegation and continuation per harness, schema enforcement, timeouts and install folders.
- `SKILL.md`: new section `Harness ports` (port table and fallbacks); the ask-tool section covers all
  harnesses instead of `clarify` only.
- `templates/analysis-questions.schema.json`: `id` and `header` fields on every question record
  (required by Codex, DeepSeek Harness, Claude Code, ZCode, OpenCode).
- Installer targets: `--agents` (universal `~/.agents/skills`), `--codex`, `--dsh`, `--zcode`,
  `--opencode`, `--cursor`, `--copilot`, `--gemini`, `--antigravity`; PowerShell switches
  `-Agents`, `-Codex`, `-Dsh`, `-Zcode`, `-Opencode`, `-Cursor`, `-Copilot`, `-Gemini`, `-Antigravity`,
  `-Hermes`.

### Changed

- `description` carries the trigger phrases (English and Russian) so harnesses that ignore
  `when_to_use` (Codex, DeepSeek Harness, ZCode, OpenCode, Copilot CLI) still match the skill;
  `when_to_use` shortened to stay inside the Claude Code listing limit (`description` + `when_to_use`
  1,536 characters).
- Recommendation marker `(Recommended)`: Hermes prints it on the first choice itself; Claude Code,
  Codex, ZCode, DeepSeek Harness and OpenCode expect it inside the first option label (rule 53).
- Per-call question caps: Hermes 5, Claude Code and ZCode 4, Codex 3 (options required, 2–3);
  DeepSeek Harness and OpenCode set no documented cap. The run limit stays 10 questions in two calls.
- Result handling: Claude Code ~60 s timeout, ZCode 5-minute auto-close with empty answers, Codex
  non-blocking outside Plan mode and DeepSeek Harness timed mode all map to skipped/timed_out;
  none of them is ever consent for stage 7.
- `output_schema` is Hermes-only; elsewhere the schema goes into the brief and the orchestrator
  validates the JSON reply.
- Skill-folder resolution: `${HERMES_SKILL_DIR}` / `${CLAUDE_SKILL_DIR}` where the harness substitutes
  them, otherwise the folder holding `SKILL.md` and relative links from it.
- Delegation: continuation per harness (Codex `send_input`, DeepSeek Harness `send_message`,
  OpenCode `subagent` sessionID; Claude Code, ZCode, Cursor, Copilot CLI start a fresh assembly
  agent and state the substitution).
- Budget and keys: keys are managed by the harness; DeepSeek prices apply to DeepSeek runs, other
  models report cost only when the harness reports it.
- Docs (README, INSTALL, USAGE, HOW-IT-WORKS, AGENT-INSTALL) in six languages updated for the new
  harnesses and installer flags.

## [0.8.1] — 2026-12-28

### Changed

- Trigger phrases: the English block comes first in `when_to_use` and in `When to Use` and now covers
  the phrases the Russian list had (`clarify it`, `clarify the task`, `clarify my prompt`,
  `write a task for an agent`, `help me think this through`, `is my prompt clear?`,
  `did I phrase this task right?`, plus `improve this prompt` / `refine this prompt`); German, French,
  Spanish and Italian trigger phrases added next to the Russian ones.
- `Version history` removed from `prompt-clarifier/SKILL.md`; the history of the skill lives in this
  file from now on.
- `Errors that became rules` (from `references/rules.md`) and `Rules journal` (from
  `references/acceptance.md`) moved out of the skill into this file: both are change logs, not
  working instructions.

## [0.8.0] — 2026-12-27

### Added

- Public repository package: the installer `install/install.sh` and `install/install.ps1`,
  the agent route `docs/AGENT-INSTALL.md`, and the CI workflow `.github/workflows/ci.yml`.
- User documentation in six languages: English (source), Russian, German, French, Spanish,
  Italian (`README.md`, `docs/*.md`, `docs/<lang>/`), with the `docs/docs-sync.sh` freshness check.
- Apache License 2.0 (`LICENSE`, `NOTICE`, `THIRD-PARTY-NOTICES.md`).

### Changed

- All skill text is English: `SKILL.md` and its references; references renamed to `rules.md`,
  `stages.md`, `acceptance.md`, `samples.md`; `scripts/kalendar.py` → `scripts/calendar.py`;
  `scripts/calendar.py` now prints English.
- Fixed structural labels and the journal format are English; the skill answers the person in the
  language of their prompt unless another language is named explicitly.
- The data folder is the `[data folder]` placeholder in the source `SKILL.md`, replaced by the installer.
- Regular review reports are saved as `runs/review-<YYYY-MM-DD>.md`.

## Version history (0.1.0 – 0.7.30)

Entries as they were recorded in `SKILL.md` up to 0.8.0; the history is maintained here from now on.

- 0.1.0 - 2026-11-25: first version.
- 0.1.1 - 2026-11-25: task result path; rule 14 on a missing subject; "usable" threshold for stage 2; "estimate" mark on cost; journal format note. All from runs at 22:45 and 22:54.
- 0.2.0 - 2026-11-25: acceptance agent: acceptance rules file, "Acceptance" and "Person's reply" sections, 3-round cap.
- 0.2.1 - 2026-11-25: analysis (stages 1 and 3) always by a separate agent; rule 16; no silent substitution.
- 0.2.2 - 2026-11-25: re-check (stage 5) by another separate agent, not the assembler; rules 18-19.
- 0.3.0 - 2026-11-25: skill text moved to English; output language follows the original prompt; Russian install and usage guide added.
- 0.3.1 - 2026-11-26: delegation block at the top of the output; journal line for delegation and for a skipped acceptance; source definition and confirmation check in the acceptance rules; stage 7 guidance for a missing subject.
- 0.4.0 - 2026-11-26: two new stages - collect technical values and check them separately (rules 20-21). Added after the acceptance caught minSdk 24 presented as the stack minimum while its own source said 21.
- 0.4.1 - 2026-11-26: triggers the person actually uses - «уточни», «уточни задачу», «подумай как».
- 0.4.2 - 2026-11-26: description in the person's language with the trigger «Уточни задачу»; the English description was visible but did not fire on a Russian request in a new chat.
- 0.4.3 - 2026-11-26: rules 22-23 - starred options are checked against each other before the block is shown, and answers reach the checkers verbatim. Stages 4b and 5 may run as one parallel pair.
- 0.5.0 - 2026-11-26: the question block is a grouped numbered list, not a table; each question carries a one-line consequence and a "own answer" line. Requested by the person after the digest run.
- 0.6.0 - 2026-11-26: questions go through the `clarify` tool (1-5 per call, first choice recommended, Other built in); the analysis agent returns a structured list; outcome/status handling; text block only as a fallback. Requested by the person after the 0.5.0 format.
- 0.6.1 - 2026-11-27: the analysis agent returns structured question records; the orchestrator renders group, question, why and if_otherwise on separate lines instead of packing them into one (the 0.6.0 cards came out as one dense line); the answers go verbatim back to the asking agent, which assembles the prompt. From the step-10 failure.
- 0.6.2 - 2026-11-27: rule 8 exception - the stage-6 confirmation is never defaulted: skipped/unanswered/timed_out/cancelled means no run, only an explicit "Yes, run it" starts stage 7. From the independent acceptance of the product-launch run.
- 0.6.3 - 2026-11-27: the clarify question is plain text (pre-wrap), so Markdown bold/italics/lists inside it show up literally as asterisks; rule 13 requires plain text, a plain group line and real newlines between fields. From the person's refusal after attempt 4.
- 0.6.4 - 2026-11-27: the "Questions and answers" log carries each question's "if otherwise" line - acceptance rule 4.2 checks the result, and a log with only short question titles reads as a question without a consequence (round-1 rejection of the onboarding run).
- 0.6.5 - 2026-11-27: rule 27 and acceptance check 6 - a template for "to fill in" fields must not fix a row count when the count is not set; a sample row next to "number not set" is a contradiction. From the step-10 rejection (one sample row in the success-criteria table, plus "30-day meeting" placed on day 29).
- 0.6.4 - 2026-11-27: rules 27-29 - added content is an assumption declared in the "Assumptions" block and in the values list, never a bare requirement; an assumption that adds a step must have a place in the fixed output format; a defect flagged by both checkers is fixed as a rule, not as text. Stage 4 says the defaults travel inside the handover block. From the step-10 run on the onboarding input (two check rounds, same defect twice).
- 0.6.6 - 2026-11-27: closed choices are the default - an open-ended question cannot be defaulted on timeout, so it forces a follow-up; the follow-up is the same decision and does not consume a new question slot; a timed-out first card means the person is away, so the second card is not spent on lower-impact questions. The values list carries content values (scope, duties, criterion, tone), and a formatting gloss gets its own "Assumptions" line. From the onboarding run where the company re-ask used up the cap and the readiness question was never asked.
- 0.6.7 - 2026-11-27: the handover block is saved as one prompt.md in artifacts (prompt, "Assumptions", "Values", "Taken by default", the Q&A log, the verified/not-verified section), because the acceptor reads the file, not the chat; when stage 7 did not start, acceptance checks the handover and returns «needs the person», not a defect; rule 21 names a count derived from a period and a step as a format choice, not a consequence.
- 0.6.8 - 2026-11-27: rule 20 and acceptance checks 2 and 4 - a default is cited as "default N (recommended option), timed_out", never as "answer N"; numbers in clarify questions, options and "if otherwise" lines follow the same provenance rule and keep their estimate qualifier ("about", "approximately"), new rule 30. From the step-10 acceptance of the onboarding handover ("8-12 pages" in the card without a source; defaults cited as answers).
- 0.6.9 - 2026-11-27: two changes. (1) Rule 11, stage 6, the output contents and acceptance check 7 - the confirmation card is never shown without the refined task: the same message prints the prompt with assumptions (or, if it does not fit one screen, 3-5 lines plus the path to `prompt.md`), and the card text names the path; from the step-10 attempt 7, where "Run it?" arrived with the task not visible above it. (2) The analysis delegation carries the output schema templates/analysis-questions.schema.json - stated/derivable/gaps split, one record per question with separate fields (rule 26) and a required recommended_set_check (rule 22), instead of free prose that merges the fields into one card line; this part appeared on disk before this chat's edit, while the version field still said 0.6.8.
- 0.7.0 - 2026-11-27: rule 31 and acceptance check 8 - a format that fixes one row per unit must be covered unit by unit in "Assumptions": a row-per-day table whose assumptions fill only some days forces invented content (both checkers flagged the empty days 3-6). Rule 21 counts the alternative in the same unit as the chosen count; rule 9 requires a referenced block to travel in the same file; rule 11 makes a defaults-only confirmation name how many decisions are defaults.
- 0.7.1 - 2026-11-28: rule 32 - the second clarify card is built against the answers already received: a question whose answer is now derivable is dropped, an option whose premise an answer invalidated is rewritten with the reason in "why I ask", and a jointly impossible answer set gets one boundary question instead of a silent reconciliation. Rule 33 - a day/week/month grid is computed with a tool and its boundaries enter the values list as "computed". The SKILL.md line that read «a second card is only for re-asking an open-ended question» is narrowed to the timed-out case.
- 0.7.2 - 2026-11-28: rule 21 - a derived count's alternative and the reason for the format choice sit in the values-list entry, not in the assembler's notes, and a reason that adds content becomes a numbered assumption: the notes do not travel with the handover, so the values check flags the entry and the person never sees the rationale. Rule 34 - a checker brief carries the list, never a self-typed total: a wrong total reads as a missing record and spends a checking round on a defect that does not exist.
- 0.7.3 - 2026-11-28: rule 35 - a clarify choice or an "if otherwise" line never invents a sum of money, a rate or a date: qualitative wording, or a number quoted from the input or an earlier answer; an "(estimate)" marker does not legalize an invented amount. Rule 30 is narrowed to counts derived from the input or an answer; stage 3 and acceptance check 2 say so. From step-10 attempt 9 (vhod-04), where the Q5 options carried "about 1 million" and "from 5 million" and the acceptor blocked twice.
- 0.7.4 - 2026-11-28: rule 36 - a timeframe question offers end dates computed from the run date with a tool, labelled "computed from DD.MM.YYYY"; bare durations ("about three months") are unsourced counts under rule 30 and give the plan no date to cut against. Rule 33 sharpened - when the horizon's end date is not a week boundary, the grid starts at the first calendar Monday and the days before it are named in "Assumptions"; «N weeks + M days» in the answer and N rows in the table must not disagree. Stages stage 3 and acceptance check 2 carry the rule.
- 0.7.5 - 2026-11-28: rule 27 sharpened and rule 37 added - a rule about how to fill the output (what a column holds, where a placeholder goes, what counts as a result) is added content and needs its own numbered assumption and values row; a values row's source is an answer, a default, a fact, a computation or a numbered assumption, never the assembly brief ("assembly brief"). Acceptance check 4 and the source list treat a brief citation as no source. Both independent checkers flagged the same two rows in one assembly (rule 29).
- 0.7.6 - 2026-11-28: rule 36 extended - the "if otherwise" line of a timeframe question also uses the computed dates or qualitative wording; a bare duration there is a defect. Acceptance check 2, stages stage 3 and the SKILL.md stage-3 line say so. From step-10 attempt 10 (vhod-04): Q8's "if otherwise" carried "with a one-month deadline" and "with a six-month deadline"; the internal 4b/5 passes missed it and the independent acceptor blocked the handover.
- 0.7.7 - 2026-11-29: rules 38-39 and three sharpenings, from the office-move run (vhod-06). Rule 38: a placeholder is inserted verbatim - no case ending or declension ("in the city of [city]", not "in the [city]"), otherwise it stops matching the assumption and the values row. Rule 39: a checker continuation that ends interrupted/timed_out is not a verdict - the partial text is the earlier answer; re-run with a fresh agent and name the interruption. Rule 20: a values row that enumerates a list from an assumption keeps every item - a shortened list under the same count contradicts its source. Rule 28: a cross-reference inside an assumption must resolve at the place it names (a claimed "link in row 13" needs the link in row 13). Rule 33: a range crossing the year boundary carries the year on both ends («28.12.2026–03.01.2027»); a single trailing year moves the start by a year.
- 0.7.8 - 2026-11-29: step 11 - the skill is an orchestrator: the stage map with per-stage acceptance lives in [stages](prompt-clarifier/references/stages.md) and runs from this chat in order, at most 3 rounds per stage then the person. The skill does not run on a schedule; the input is the prompt text or path named in the request. Before a run it collects a feedback line from runs/journal.md (runs, accepted without edits, average rework). Limit per run $0.02 (estimate); the result goes to the chat and artifacts/<date>-<topic>/.
- 0.7.9 - 2026-11-29: step 12 - the regular review is built in: weekly on Monday 10:00 (UTC+3), a separate agent on the strongest model, figures from runs/journal.md (rework per task, accepted without edits, runs, time, cost), best and worst, market check, at most 3 changes with evidence; no history - skipped; the report goes to runs/razbor-<date>.md and this chat; the person decides.
- 0.7.10 - 2026-11-29: the regular review runs on Monday 7:00 (UTC+3), not 10:00 - the person's choice.
- 0.7.11 - 2026-11-29: run limit raised from $0.02 to $0.10 after the first review (measured max $0.10, average $0.051 over 16 runs); cache-stable prefix and off-peak runs noted. Target for the next 10 runs: average $0.03-0.035. From `runs/review-2026-11-29.md`, item 2.
- 0.7.12 - 2026-11-30: rule 6 - an option is written as a finished requirement, not a sketch: a timed-out option is pasted into the prompt as the answer, so a dangling "from …" inside it becomes the offer wording. Rule 35 - a percentage is a rate and is never invented ("most of the budget on context" instead of "20 % for tests"). Rule 32 - the second card draws on the gaps the analysis agent named in `gaps_summary`, not on questions improvised at render time. The pre-run feedback line gets its own `## YYYY-MM-DD feedback` block with three named fields, outside the run-entry format. From a two-card run where card 2 timed out and two defaults entered the prompt.
- 0.7.13 - 2026-11-30: rules 40-43, from a run that needed three assembly rounds and three checking rounds on one package. Rule 40: the roles are named before the deliverables - the executor has no ad cabinet, budget, phone or demo stand, and each dated step says who acts (both checkers blocked on an agent «launching» a campaign). Rule 41: the package is written to package.md in the run folder and the checkers get that path with the input and answers verbatim instead of a pasted 30 KB brief. Rule 42: a fix round is a numbered list with the exact replacement wording - a prose «fix the defects» brief left eleven defects standing and created eight new ones. Rule 43: a boundary named rather than dated («last day of block 5») carries its date and is checked against that block's own day list. Rule 20: a count in prose glue counts as a value.
- 0.7.14 - 2026-11-30: rule 44 and acceptance check 9 - a term that flips the verdict is defined by a numbered assumption cited at the criterion, and every action sentence names its performer with the artefacts due before the step that consumes them. From the demand-test handover (independent check blocked on "pilot agreement", and on a pack due 31.12 that a launch on 07.12 already needed).
- 0.7.15 - 2026-11-30: rule 45 - at the round cap the orchestrator may apply one-line factual fixes itself, names them in "What was verified" and re-runs only the affected check, instead of spending a fourth assembly round or shipping a known defect. Rule 34 sharpened - the ban on self-typed totals covers the handover too: the acceptor counts the table, so "all 48 rows" against 49 on disk is a defect the round-1 acceptor caught.
- 0.7.16 - 2026-12-04: rules 46-47 and acceptance check 10. Rule 46: every numbered step of the input needs a named place in the output - a document section, a gap-register row or an explicit "outside the stage" line - and the details it introduces (an interface, a network, a failure case) are quoted there, not just the step title; an assembled section list named steps 1-6 and still dropped the draft's dual-interface LAN and migration contour. Rule 47: content that exists verbatim in the input may be restored by the orchestrator before the checks, named in "What was verified" as an outside fix, with the checkers told the file changed. The journal is appended, never patched: a find-and-replace on the last line normalizes line endings across the file and shows a one-block addition as a whole-file diff.
- 0.7.17 - 2026-12-04: rule 9 - the handover is self-contained: a task that says "work from the draft" carries the draft verbatim as "Appendix", because a path to the run's input file is not an input the executor has. Rule 20 - a tiered specification keeps its tier name: 4 GB / 40 GB on a page that also lists a 3 GB minimum is the «reasonable» tier, and calling it "documented minimum" is a false fact. Rule 37 - "not verified" is not a source: the row leaves "Values" and the negative claim lives in "Verified and not verified". Acceptance checks 4 and 8 carry the same.
- 0.7.18 - 2026-12-05: rules 48-50. Rule 48: an option that removes a requirement of the draft names the requirement and the specific capability lost, not a general "weaker". Rule 49: a reply that corrects defaulted answers is stage-4 input, not the stage-6 confirmation; rebuild and ask again. Rule 50: a vendor option's behavior is taken from the control label and help sentence, not from the option name - «Static route filtering» enables a bypass, and the polarity was inverted in an assembled document.
- 0.7.19 - 2026-12-14: journal append recipe - append-mode Python with newline='' (the file mixes CRLF and LF), and the feedback block built from the latest review plus a count of "run" headings; gather facts with paths (working directory, grep of neighbouring project folders, latest review) before the analysis is dispatched; the schema's `question` is the sentence alone - an "If otherwise" put inside it duplicates the consequence line the orchestrator renders from `if_otherwise`.
- 0.7.20 - 2026-12-14: a timed_out card with locked answers is not «with no answers» - those answers stay, and card 2 is built from `gaps_summary` against them (rule 32); an "If otherwise: …" tail left inside a returned `question` is split off so the consequence prints once; the handover `prompt.md` is assembled as cp package.md + patch header/footer, which also covers unattended turns where script/heredoc calls are refused by the approval policy.
- 0.7.21 - 2026-12-14: rule 51 written into rules.md (partially answered timed_out card -> card 2 from gaps_summary against the locked answers) and rule 52 (unattended-turn recipe: write_file + cp + patch + cat >>); acceptance check 5 narrowed to a timed-out first card with no answers so a partially answered card 1 followed by card 2 is not flagged.
- 0.7.22 - 2026-12-14: «Person's reply» covers a post-run follow-up (the run is accepted and executed; the person sends a one-line change to the result): one short clarify about scope with recommended options first, defaults on timeout, patch the delivered file in place, refresh the artifacts copy, correct the counts in the "What was verified" line of prompt.md, append a "Addendum" line to the journal; the stages are not reopened.
- 0.7.23 - 2026-12-14: «Person's reply» sharpened for repeated follow-ups on a delivered document: a rule-stating follow-up is executed directly (the scope card only when a real choice exists); check coverage by grep first and name the partial coverage; append a numbered section rather than rewriting; update the document's own reading guide and enumerating intro, add a cross-reference from the rule paragraph, and disambiguate a new term that collides with an existing one.
- 0.7.24 - 2026-12-23: rules 53-54. Rule 53: strip a recommendation marker ("— recommended") the analysis agent puts inside an option before the clarify call and before quoting it as "answer N". Rule 54: acceptance runs on prompt.md at the handover, before the confirmation card - "needs the person" is its normal verdict while the yes is not yet given, and the three-line block names the round instead of "not run". Also repaired the missing newline before rule 51 in rules.md. From the WB interview-prep run: 5/5 answers in one card, 7 provenance defects in check round 1 closed by one numbered fix round, clean in round 2.
- 0.7.25 - 2026-12-23: rules 55-57, from the post-execution acceptance of the WB interview-prep run: update prompt.md with the confirmation and the execution result before an acceptance pass that runs after the yes (rule 55); a count of variants, items or volume in an option is an unsourced number - write the trade-off qualitatively (rule 56); a «link and date for every figure» requirement covers the summary and answer blocks too, each with its own "Sources" block (rule 57).
- 0.7.26 - 2026-12-24: references/zecaro-project.md - a domain dossier for Zecaro drafts (project layout, install-kit flags and install behaviour, manifest profiles, corpus gaps such as a draft term absent from the files); pointer bullet in Folders. From the install-kit selective-install run: the dossier replaces re-reading the 86 KB rulebook and installer scripts before the analysis dispatch.
- 0.7.27 - 2026-12-24: rules 58-62, from two check rounds on the install-kit selective-install package: id-to-path mapping and source-vs-mirror paths (rule 58); every scope of a multi-scope tool (rule 59); acceptance scenarios checked against the host's actual state and isolated (rule 60); step order inside an ordered algorithm (rule 61); grep of the fixed places before the next check round and a full re-check after a fix moved text (rule 62).
- 0.7.28 - 2026-12-25: rule 55 sharpened - the post-execution patch of prompt.md also replaces the package's own "Verified and not verified" block (it still says "the task has not been executed" and the acceptor blocks on it) and every footer scenario note must match the artefacts in the run folder (no «dry-run» next to copied files). Rule 63 - stage 7 on a tool that ships instructions: exercise the documented short-prompt route with a fresh agent and grep the human docs for the changed flags, paths and counts; gaps fixed in the same task. references/zecaro-project.md refreshed to install-kit 1.3.0 (selection flags, agents/scope.yaml, zecaro-adopt, 9 common skills).
- 0.7.29 - 2026-12-25: clarify timeout note in «Questions through clarify» - Hermes `agent.clarify_timeout` (seconds, <=0 = unlimited, default 90, legacy `clarify.timeout` wins when set); references/zecaro-project.md gains the kit's clarify block (`agents/clarify.yaml`, `--clarify-timeout <сек|off>`, `zecaro-clarify.sh/.ps1`, verify 39/39).
- 0.7.30 - 2026-12-27: references/zecaro-project.md rewritten for the ZecaroMultiagent repository (kit only under install-kit/, payload docs in five languages, section 13 development practices, docs-sync stamp recipe, CI checks); Person's reply names the translated-kit follow-up path.

## Rule change logs (from the skill references)

Moved out of `prompt-clarifier/references/rules.md` and `prompt-clarifier/references/acceptance.md` in 0.8.1; maintained here from now on.

### Errors that became rules (rules.md)

| Date | Error | Cause | Correct way | How to check |
|---|---|---|---|---|
| 2026-11-27 | the clarify card showed group + question + why + if_otherwise as one dense line | the orchestrator packed structured fields into a single string | render each field on its own line; keep the agent's record structured; send the answers back to the asking agent verbatim | the card shows separate lines; the assembly input quotes the answers word for word |
| 2026-11-27 | the plan was executed after the confirmation card came back skipped | rule 8's defaulting was applied to the confirmation card | never default stage 6: only an explicit "Yes, run it" runs stage 7; otherwise stop | the output records an explicit yes; a skipped card is reported as no run |
| 2026-11-27 | Markdown bold/italic inside the clarify question showed up literally as asterisks in the desktop card | clarify renders `question` as plain text with pre-wrap; the orchestrator wrote Markdown | plain text only: no **, *, backticks or lists; group label on its own plain line; real newlines between fields | open the card: no asterisks or backticks; every field on its own line |
| 2026-11-28 | two added requirements - placeholder slots for industry/offer and the column-filling rule - stood in the prompt as bare text, and their values rows cited "assembly brief" | a rule about how to fill the output reads as a style note, not as content; the assembly brief felt like a source | rule 27 names formatting rules as added content; rule 37 bans the brief as a source; every added rule gets an A-number and a values row | every prompt sentence that adds a rule carries an A-number; every values source is an answer, a default, a fact, a computation or an assumption |

### Rules journal (acceptance.md)

| Date | Rule | Why added |
|---|---|---|
| 2026-11-26 | 3.3, 4.2, 4.3, thresholds | clarify integration: first choice is the recommendation, Other is built in, statuses drive defaults |
| 2026-11-27 | checks 2, 4, threshold | step-10 attempt 6: "8-12 pages" in the card had no source; defaults cited as "answer"; the open-ended follow-up was not reflected in the threshold |
| 2026-11-27 | checks 4, 8, threshold | two independent checkers of one run both found days 3-6 empty: a mandated row per day needs a block per day, not just a place per assumption |
| 2026-11-28 | check 4, source list | both checkers of one assembly flagged added formatting rules whose values rows cited "assembly brief" |
| 2026-12-04 | check 10 | an assembled section list named steps 1-6 but dropped step 3's two logical LAN interfaces and the migration contour; the orchestrator restored them from the input before the checks (rule 47) |
| 2026-12-04 | checks 4, 8 | a values row sourced "not verified" and a task that said "work from the draft" without the draft inside the package: both leave the executor or the acceptor nothing to check (rules 9, 37) |
| 2026-12-14 | check 5 | a card that returns timed_out with locked answers is partially answered: card 2 rebuilt against those answers is legal (rule 51); only a card with no answers forbids a second card |
| 2026-12-23 | confirmation check | post-execution acceptance saw prompt.md frozen at handover: no yes recorded and "the document has not been created yet" next to a delivered document (rule 55) |
