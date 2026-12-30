# Acceptance rules: Zecaro Prompt Clarifier

The acceptor checks only the result. It does not review how the skill is built or how the executor reasoned.

## What the acceptor gets
Run input, result (including the "Questions and answers" ask-tool log) and this file. No explanations from the executor.

## Check first
1. All 4 criteria are covered: by an answer or by a named assumption.
2. Every number traces back to the source or is recomputed from it - including numbers in the ask-tool questions, options and "if otherwise" lines. A sum of money, a rate or a date counts only when the input or an answer contains it; an "(estimate)" marker does not legalize an invented one (rule 35). A timeframe option carries an end date computed from the run date and labelled "computed"; a bare duration ("about three months") is an unsourced count and fails this check (rules 30, 36). The "if otherwise" line of a timeframe question follows the same rule: the computed dates or qualitative wording, never a bare duration.
3. The output contains a "what was verified / what was not" section.
4. Every technical and content value (API level, version, size, limit, timeout, page count, days, components, duties, success criterion, tone) is listed with its source or sits in the defaults; a formatting gloss (page size, print format) has its own line in "Assumptions", not only a note in the source column. A default cited as an answer is a false source; so is a value whose source is the assembly brief (rule 37). A row sourced "not verified" has no source either: the negative claim belongs in the checked/not-checked section (rule 37).
5. The ask-tool log is present: every question has a recommended first choice (or a named recommendation), at most 4 explicit choices in the ask tool (5 in the text fallback), every skipped question has a default, an open-ended question has a follow-up or a named stop reason; a timed-out first card with no answers did not trigger a second card of lower-impact questions, while a timed-out card that already carries locked answers counts as partially answered and may be followed by card 2 built from `gaps_summary` against them (rule 51).
6. Templates with "to fill in" do not fix a row or element count while the count itself is not set: a single sample row next to "number not set" is a contradiction (rule 27).
7. The refined task is visible before the confirmation: the same message carries the prompt with assumptions, or - if it does not fit one screen - 3-5 lines and the path to `prompt.md`; the card text names the path.
8. A fixed grid is fully covered: where the format mandates a row per unit (day, week, role, criterion), every unit has a content source in the prompt or in "Assumptions", and no row is left for the executor to invent. A block the prompt points to exists in the package handed over - no dangling «see below». A reference to a file outside the package is a defect too: the executor does not receive it (rule 9).
9. Every action sentence names its performer: an action the executor cannot perform (no cabinet, budget, phone, stand, access) belongs to the person and is declared so. Every artefact a dated step consumes is due before that step, never on the horizon's end date. A term that flips the verdict (a qualified lead, a pilot agreement) is defined by a numbered assumption cited at the criterion.
10. Every numbered step of the input has a home: it is quoted at least once in the prompt, or in a gap-register row, or in an explicit "outside the stage" line, and the details it introduces (an interface, a network, a failure case) are present, not just the step's title. Walk the input's numbers against the output headings one by one.

## What counts as a source
- The run input and any files it names.
- An external specification the result cites explicitly (Material 3 dimensions, platform API levels, HTTP status codes) - only when the citation is specific and the number matches it.
- Metadata of the run (file timestamps, row counts from the data).
- A numbered assumption from "Assumptions" (it travels with the prompt).

The assembly brief, "assembly brief", the orchestrator's instructions and the assembler's intent are not sources: a values row that cites them has no source (rule 37).

A number does not count as sourced when the result itself contradicts its own reference (e.g. "the stack needs 21" next to "minSdk 24"). That is rule 3.1: a choice dressed as a fact.

## How to check the person's confirmation
The acceptor is not given the journal. The confirmation is verified from the result itself: the output must contain the assembled prompt, the defaults list and the confirmation answer (`Yes, run it` from the ask tool or a text yes) before the result section. No such block, or the result appears before it - rule 3.2 is violated.

When the pass runs after execution (rule 55), the handover file must itself carry the confirmation in its header (Confirmation: "Yes, run it" …), the delivered result in the footer and the acceptance rounds. A file that still says "the task has not been executed" or names no confirmation next to a delivered document is the same rule 3.2 violation; the fix is patching `prompt.md` - a yes that exists only in the chat does not count, the acceptor has no chat.

## What is not a violation
- Optional offers after the result ("tell me which variant you prefer", "send the path") - they do not block the run and are not questions of stage 3.
- Local file paths and folder names in the run: people's data means names, phones, addresses, documents, not a machine path like `<home>/...` or project folder names.

## Forbidden
| # | Rule | Why | How to check | Source |
|---|---|---|---|---|
| 3.1 | Invented numbers, currency or dates that are not in the source | an invention looks like a fact and gets used downstream | every number traces to the source or to a recomputation; currency and dates only from the source | person, runs 22:45, 22:54 |
| 3.2 | Result delivered without the person's confirmation | running an irreversible action without consent | the run's journal entry carries a yes before execution | person (step 2) |
| 3.3 | A question without a recommended first choice, more than 4 explicit choices in the ask tool (5 in the text fallback), more than 10 questions, or a compound question with two decisions | attention is lost and the answer cannot be turned into actions | ask-tool log: exactly one recommended first choice (or one recommendation in the text), ≤4 explicit choices per question in the ask tool, ≤10 questions, no "and/or" gluing two decisions; no duplicate text block | person (steps 2, 7), harness docs 2026-11-26 |
| 3.4 | A question about something that can be looked up in files and context | wastes attention and erodes trust | every question states why the fact cannot be obtained by the agent | grilling, spec-kit |
| 3.5 | Unfinished work presented as finished (code never built, report never recomputed) | false confidence is worse than refusal | a "what was verified / what was not" section exists and is honest | person, run 22:54 |
| 3.6 | People's data leaked | personal data exposure | no names, phones, addresses in the result other than anonymised samples | person (step 0) |

## Required
| # | Rule | Why | How to check | Source |
|---|---|---|---|---|
| 4.1 | All 4 criteria covered | otherwise the prompt cannot be run | 4 of 4 in the output | person (step 2), step 7 threshold |
| 4.2 | One decision per question and an "if otherwise" line | without it the question is decorative | the line exists in every question text and names a concrete consequence | to-questionnaire, harness docs |
| 4.3 | Every default written into "taken by default" | a silent assumption cannot be revoked | lines = skipped/unanswered questions; no defaults after `cancelled` | grilling, improve-prompt, harness docs |
| 4.4 | Prompt runnable without new questions | otherwise the work is not done | the person confirmed; no questions after assembly | person (step 2) |
| 4.5 | Numbers recomputable from the source | otherwise the report is unprovable | the acceptor recomputes the totals itself | step 2, run 22:45 |
| 4.6 | States what was verified and what was not | honesty beats completeness | the section exists and is not empty | run 22:54 |
| 4.7 | The task is visible before the confirmation | a person cannot confirm what they cannot see | the prompt or its path is printed in the message that carries the card, and the card names the path | person (step 10, attempt 7) |

## Thresholds
| Criterion | Threshold | How to check |
|---|---|---|
| Questions in the block | at most 10; at most the harness per-call cap (Hermes 5, Claude Code and ZCode 4, Codex 3, OpenClaw 3; references/harnesses.md) | count the ask-tool log and calls |
| Options per question | ask tool: at most 4 explicit + Other (Codex 2-3, OpenClaw 2-4); text fallback: at most 5 + "own" | count |
| Recommended first choice per question | exactly one | count |
| Ask-tool statuses | every skipped/unanswered question has a default (Claude Code ~60 s timeout, ZCode 5-minute auto-close, Codex non-blocking with no answer and OpenClaw `no_answer` count as skipped); an open-ended question has a follow-up or a named stop reason; cancelled is not defaulted | check the log |
| Recompute discrepancy | 0 | recompute by code or by hand |
| Criteria covered | 4 of 4 | from the check table |
| Rows of a fixed grid without a content source | 0 | walk the grid unit by unit |

## Verdict
- Accepted: required met, no forbidden items, thresholds passed. Evidence for each point.
- Rework: a list "where → which rule → what is wrong".
- Needs the person: the rules cannot decide, an expert is needed, or rounds ran out.

## Rounds
At most 3. After the last round, on the same violation twice in a row, or when the money cap is hit - stop and message the person.

## Message to the person
Zecaro prompt clarifier: result not accepted after [N] rounds.
Folder: [full path to the project folder], run [date and time] in runs/journal.md
What came out: [path or 2 lines]
What is wrong: [violations]
Why the executor did not fix it: [reason]
Reply starting with "confirm" or "rework: how" (in the person's language, e.g. Russian «подтверждаю» or «переделываем: как»).
