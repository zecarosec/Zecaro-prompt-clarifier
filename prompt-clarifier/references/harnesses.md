# Harness ports: Zecaro Prompt Clarifier

The stages, the 63 rules and the acceptance rules are the same in every harness. What differs is the **ports**: the ask tool, the delegation tool, the field names, the per-call caps, the result shape and the folder the skill lives in. Detect your harness from the tools you actually have and use its row everywhere in `SKILL.md` and `rules.md`.

Checked December 2026 against the harness documentation and sources: Hermes Agent, Claude Code, Codex CLI, DeepSeek Harness (dsh), ZCode (Z.ai), OpenCode, OpenClaw, Cursor, GitHub Copilot CLI, Gemini CLI, Antigravity, Cline/Kilo Code/Roo Code. When a harness is not listed, or a named tool is not in your tool list (disabled tool, subagent without it), fall back to the text block from rule 13 and say so.

## Port table

| Harness | Ask tool | Delegate tool (continue) | Schema (`output_schema`) | Invoke the skill |
|---|---|---|---|---|
| Hermes Agent | `clarify` | `delegate_task` (`action: continue` on the same `subagent_id`) | yes, enforced | `/prompt-clarifier` |
| Claude Code | `AskUserQuestion` | Task subagent (no continue) | no - inline the schema | `/prompt-clarifier` |
| Codex CLI | `request_user_input` | `spawn_agent`, then `send_input` / `wait` / `resume_agent` / `close_agent` | no - inline | `$prompt-clarifier` or `/skills` |
| DeepSeek Harness (dsh) | `ask_user_question` | `subagent`, then `send_message` / `wait_agent` / `list_agents` / `interrupt_agent` | no - inline | user-invocable command catalog (`skill` tool for the model) |
| ZCode (Z.ai) | `AskUserQuestion` | subagent (no nesting, no documented continue) | no - inline | `$prompt-clarifier` or the `/` menu |
| OpenCode | `question` | `subagent` (returns a `sessionID`; pass it again to continue) | no - inline | `/` menu or the skill tool |
| OpenClaw | `ask_user` | `sessions_spawn`, then `sessions_send` (mode `resume`) / `sessions_yield` | no - inline | `/prompt-clarifier` or `/skill prompt-clarifier` |
| Cursor | `AskQuestion` | custom subagents (no documented continue) | no - inline | picked by the agent from `description` |
| GitHub Copilot CLI | `ask_user` | `task` (run subagents), `write_agent` (message a running agent), `read_agent` | no - inline | `/prompt-clarifier` |
| Gemini CLI | `ask_user` | subagents | no - inline | `activate_skill` (with a consent prompt) or a custom command |
| Antigravity | not documented in the sources checked - if `ask_user` is absent, use the text block | subagents (`.agents/agents/<name>.md`), background | no - inline | `/prompt-clarifier` |
| Cline / Kilo Code / Roo Code | `ask_followup_question` | `new_task` subtask (no continue) | no - inline | `/` menu |
| none of the above | text block (rule 13) | do it yourself, write "analysis not delegated" | n/a | paste the body of `SKILL.md` |

## Ask tool: fields, caps and result shapes

Universal rules stay: at most 10 questions per run, at most two cards, 1-4 explicit choices with the recommended one first, "Other" is always added by the tool, one decision per question, every field on its own line. Per harness:

### Hermes Agent - `clarify`
- One call carries 1-5 questions (`questions` array); a run uses at most two calls.
- Per question: `question` (plain text, newlines preserved; no Markdown), `choices` (max 4; the tool prints "(Recommended)" on the first one and adds "Other" itself), `multi_select` (optional).
- Result: `outcome` (`submitted`, `cancelled`, `timed_out`, `undelivered`, ...) and per-question `status` (`answered`, `skipped`, `unanswered`, `cancelled`, `timed_out`); the answer text is `user_response`.
- Timeout: `agent.clarify_timeout` in the active profile's config.yaml (seconds; 0 or less = wait indefinitely; default 90; a legacy `clarify.timeout` key overrides it). `hermes config set agent.clarify_timeout 0`; `hermes config get agent.clarify_timeout`; `hermes -p <profile> config get agent.clarify_timeout`.
- The analysis agent cannot call it; the orchestrator sends the questions.

### Claude Code - `AskUserQuestion`
- 1-4 questions per call. Each: `question`, `header` (max 12 characters - shorten the group name when it is longer, e.g. `Rely on`), `options` (2-4, each `label` + optional `description`), `multiSelect`.
- Put "(Recommended)" at the end of the first option's label - the tool does not add it; "Other" is appended automatically.
- Timeout about 60 seconds (Agent SDK). A timed-out or empty answer counts as skipped.
- Not available inside a subagent (the Task subagent has no way to ask the person): only the orchestrator asks - which is what this skill does.
- Subagents start with a fresh context on every Task call: there is no way to continue the same subagent. Continue = new assembly agent with the full brief, and state the substitution.
- The delegation has no JSON-schema enforcement: paste `templates/analysis-questions.schema.json` into the brief and validate the reply in the orchestrator.

### Codex CLI - `request_user_input`
- Tool name is namespaced `message_user.request_user_input` when namespaced tools are on.
- 1-3 questions per call. Each: `id` (short snake_case), `header` (max 12, shorten the group name when needed), `question` (one sentence), `options` (2-3, each `label` + `description`). Append "(Recommended)" to the first option's label; the client adds "Other".
- Every question must carry non-empty options: an open-ended question cannot be asked through the tool - ask it as plain text instead.
- Available only in the modes that enable it; blocking only in Plan mode, non-blocking in other modes (an answer that arrives later is still an answer; no answer = skipped). Outside the enabled modes use the text block.
- Subagents: `spawn_agent` starts one (depth limit), `send_input` continues the same agent with a follow-up, `wait` waits, `resume_agent` resumes, `close_agent` closes; the v2 names are `followup_task`, `send_message`, `list_agents`, `interrupt_agent`.
- No JSON-schema enforcement: paste the schema into the brief and validate.
- Skill invocation: `$prompt-clarifier` in the composer, or `/skills` to list and enable.
- Frontmatter: only `name` (max 64) and `description` are read; `when_to_use` is ignored. The description must carry the trigger phrases. The skill can be limited by `agents/openai.yaml` (`policy.allow_implicit_invocation`).

### DeepSeek Harness (dsh) - `ask_user_question`
- `questions` array; each: `id`, `question`, optional `header`, `options` (`label`, optional `description`), `multi_select` (optional). Put the recommendation first and end its label with "(Recommended)"; the person can always type a custom answer (the tool reports it beside `selected`).
- Blocking by default. Timed mode: `mode: timed` with `timeoutMs` in the plugin config (`timeout_ms` in docs; `-1` = wait indefinitely). An answer item with empty `selected` and no custom answer means the question was skipped: continue without it, do not ask again, and do not treat the skip as consent.
- Subagents: the `subagent` tool, then `send_message`, `wait_agent`, `list_agents`, `interrupt_agent`. Local child sessions accept follow-ups (continue); nesting is depth-limited.
- No JSON-schema enforcement: paste the schema into the brief and validate.
- Skill folders: `<project>/.dsh/skills`, `<project>/.agents/skills`, `<dshHome>/skills` (`~/.dsh/skills`), `~/.agents/skills`, configured extra dirs; `<name>/SKILL.md` or a flat `<name>.md`; nested `**/SKILL.md` is not scanned.
- Frontmatter: `name` (kebab-case), `description` (the model catalog truncates it at 500 characters by default - keep triggers in the first ~480), `disable-model-invocation`, `user-invocable` (both default true; user-invocable skills appear in the human command catalog).
- `when_to_use` is ignored.

### ZCode (Z.ai) - `AskUserQuestion`
- 1-4 questions per call; each: `question`, `header`, `options` (`label`/`description`), `multiSelect`; "Other" is always available; append "(Recommended)" to the first option label.
- **Auto-resolution**: by default the tool closes after about 5 minutes with empty answers and the model continues (a setting can disable it; the ExitPlanMode approval is not auto-timed). An empty answer is skipped, never consent - the stage-6 confirmation card must be re-asked or the run stops.
- Skills: `$prompt-clarifier` in the composer or the `/` menu, auto-selected by description; `name` lowercase letters/digits/hyphens, `description` max 1,024 characters and decides auto-use; unknown frontmatter fields are ignored (`when_to_use` does nothing).
- Subagents: built-in general-purpose and Explore plus custom agents; no nesting (a subagent cannot dispatch subagents); foreground or background; no documented continuation of the same subagent - start a fresh assembly agent with the full brief and state the substitution.
- No JSON-schema enforcement: paste the schema into the brief and validate.

### OpenCode - `question`
- `question` tool: each question has a short `header`, `prompt`, `choices`, `multiple` (multi-select); a free-form answer is always available; dismissing the form cancels the question (treat as `cancelled`).
- Subagents: the `subagent` tool starts a child session and returns its `sessionID` (the agent ID, a short description and a complete prompt); subagents run in the background; pass the same `sessionID` to continue the child.
- Skill folders: `~/.config/opencode/skills`, `~/.claude/skills`, `~/.agents/skills`; project `.opencode/skills`, `.claude/skills`, `.agents/skills`. The skill id is its path - keep the folder named `prompt-clarifier`.
- No JSON-schema enforcement: paste the schema into the brief and validate.

### OpenClaw - `ask_user`
- One call carries 1-3 questions (`questions` array). Each: `id` (snake_case answer key), `header` (short label, truncated to 12 characters - use a shortened group name), `question` (Markdown allowed), `options` (2-4, each `label` + optional `description`), `multiSelect` (optional). Put the recommended option first and add "(Recommended)" to its label; never add an "Other" option - the person can always type a free-text answer.
- `timeoutSeconds` (per call; default 900, clamped 30-3600). On expiry or cancellation the result is `status: "no_answer"` and the agent continues with its best judgment - treat it as skipped, never as consent.
- Result: `{ "status": "answered", "answers": { "answers": { "<id>": ["<label or free text>"] } } }`. Other statuses: `no_answer`, `ready_to_verify`, `action_unresolved`. The tool also has a `requiredAction` mode for a manual human step (not used by this skill).
- Hidden subagents and ACP sessions do not have `ask_user`: only the orchestrator asks, which is what this skill does.
- Subagents: `sessions_spawn` starts a background sub-agent session (returns a `runId`; context `isolated` by default or `fork`; `visible: true` for a child you want to open or steer). The child reports its result back to the parent; `sessions_yield` ends the turn and waits for the results. `sessions_send` sends a message to a session by `sessionKey`, `label` or `agentId`: `mode: "resume"` continues a paused child task, `followup` starts its own turn, `steer` joins the active run. `sessions_history` reads a transcript; `subagents` lists or cancels background runs. Subagents can spawn their own subagents up to depth 5 by default (`maxSpawnDepth` can lower it to 1).
- No JSON-schema enforcement: paste the schema into the brief and validate.
- Skill folders: `<workspace>/skills` (highest), `<workspace>/.agents/skills`, `~/.agents/skills` (only while the state dir is the default `~/.openclaw`), `<state-dir>/skills` (`~/.openclaw/skills`), extra dirs (`skills.load.extraDirs`) and plugin skills; subfolders up to 6 levels deep. The slug comes from the `name` field (or the directory name): lowercase letters, digits, hyphens.
- Frontmatter: `name`, `description` (one line; guidance about 160 characters, hard cap 1,024 bytes; shown to the agent and in slash-command discovery), `user-invocable` (default true), `disable-model-invocation` (default false), optional `metadata.openclaw` gating (`requires.bins`, `requires.env`, `requires.config`, `os`). `when_to_use` is ignored.
- In the body, `{baseDir}` resolves to the skill folder.
- Invoke: the generated slash command `/prompt-clarifier` or `/skill prompt-clarifier`; `$prompt-clarifier` references the skill in a message (Control UI or channels). Reload with a new session (`/new`) or `openclaw gateway restart`; `openclaw skills list` and `openclaw skills check` show what the agent sees.

### GitHub Copilot CLI - `ask_user`
- `ask_user` asks the person; `--no-ask-user` disables it (then use the text block).
- Subagents: `task` runs subagents, `write_agent` sends a message to a running agent, `read_agent` checks status, `list_agents` lists them.
- Skill invocation `/prompt-clarifier`; personal skills `~/.copilot/skills`, `~/.agents/skills`; project `.github/skills`, `.agents/skills`, `.claude/skills`; frontmatter supports `disable-model-invocation` and `user-invocable`.

### Gemini CLI - `ask_user`
- `ask_user`: `questions` array with `question`, `header`, `type`, `options`.
- The skill is activated through the `activate_skill` tool; the harness asks the person to confirm the skill once (a consent prompt, not a stage-3 question).
- Subagents and custom commands exist. Note: for unpaid and Google One users Gemini CLI was replaced by Antigravity CLI on 18 June 2026.

### Antigravity
- Skills: `.agents/skills` (legacy `.agent/skills`), `~/.gemini/config/skills`, `~/.agents/skills`; invoke `/prompt-clarifier`.
- Subagents: `.agents/agents/<name>.md`, background execution; no nesting.
- The ask tool is not documented in the sources checked (December 2026): if the tool list has no `ask_user`, use the text block from rule 13.

### Cline / Kilo Code / Roo Code - `ask_followup_question`
- `ask_followup_question` asks one question with 2-4 suggested answers (`follow_up`); the person can type another answer. Map `choices` to the suggestions (max 4), put the recommendation first and name it in the question text.
- Subtasks: `new_task` (no continuation - start a fresh assembly agent with the full brief).
- Kilo Code reads `~/.agents/skills`; the Cline and Roo Code skill folders were not verified - install into `~/.agents/skills` and check the harness menu.

### No ask tool
Print the grouped numbered list from rule 13 (2-4 groups, numbered options with ★, "if otherwise", "own answer"). The result is read as text: an answer named by the person counts as `answered`, silence counts as `skipped`.

## Result mapping (universal statuses)

| Status | How to read it per harness |
|---|---|
| `answered` | Hermes: `status: answered`, text is `user_response`. OpenClaw: `status: answered`, `answers.answers.<id>` holds the chosen labels or the free text. Others: the chosen option (verbatim, including its label) or the free text typed under "Other" (Codex/DSH `is_other`, OpenCode free-form). |
| `skipped` / `unanswered` | Hermes: `skipped` / `unanswered`. Claude Code: timeout (~60 s) or empty answer. Codex: no answer (non-blocking). DeepSeek Harness: empty `selected` and no custom answer. ZCode: empty answer after the 5-minute auto-close. OpenClaw: `status: no_answer` (expired or canceled). |
| `cancelled` | Hermes: `cancelled`. OpenCode: the question form was dismissed. Stop and ask what to change; do not default the batch. |
| `timed_out` | Hermes: `timed_out`. DeepSeek Harness: timed mode expired. Claude Code / ZCode: the card closed with no answer. Keep the locked answers, default the rest to the first choice and say which. |
| `undelivered` | Hermes: no chat surface. Elsewhere: the tool is not in the tool list - print the text block instead of stopping. |

**Confirmation is never defaulted.** A skipped, unanswered, timed-out, auto-closed (ZCode), `no_answer` (OpenClaw) or cancelled confirmation is not consent; a non-blocking Codex question with no answer is not consent either. Only an explicit "Yes, run it" starts stage 7.

## Delegation and continuation

| Harness | Start | Continue the same agent | Nested subagents |
|---|---|---|---|
| Hermes | `delegate_task` (foreground or background) | `delegate_task` action `continue` with the same `subagent_id` | a delegated agent cannot spawn agents |
| Codex CLI | `spawn_agent` | `send_input` (v2 `followup_task`) to the same agent | depth limit |
| DeepSeek Harness | `subagent` | `send_message` to the child | depth limit |
| OpenCode | `subagent` (returns `sessionID`) | `subagent` with the same `sessionID` | depth limit (one level by default) |
| OpenClaw | `sessions_spawn` (background, returns `runId`) | `sessions_send` to the child with `mode: "resume"` (a plain send to your own paused child does the same); `sessions_yield` waits for results | allowed, depth up to 5 by default (`maxSpawnDepth`) |
| Claude Code | Task subagent | no - new agent with the full brief | subagents cannot spawn subagents |
| ZCode | subagent | no - new agent with the full brief | no nesting |
| Cursor | custom subagent | no documented continue | - |
| Copilot CLI | `task` | `write_agent` to a running agent | - |
| Cline / Kilo / Roo | `new_task` | no - new agent with the full brief | - |

Where the harness cannot continue the analysis agent, stage 4 runs in a new assembly agent that receives the input draft, the questions and the answers verbatim; state the substitution (as `SKILL.md` already allows).

A continuation or subagent call that comes back `interrupted` or times out is not a verdict: re-run the check with a fresh agent and name the interruption (rule 39).

## Schema enforcement

- Hermes: pass `templates/analysis-questions.schema.json` as the `output_schema` parameter of `delegate_task`; the harness validates the reply.
- Every other harness: no JSON-Schema enforcement. Paste the schema into the brief, require one JSON object in the reply, check the fields and required keys in the orchestrator, and send a non-conforming reply back (rule 26).

## Skill packaging, invocation and folders

| Harness | User skills root | Project skills root | `description` / `when_to_use` | Invoke |
|---|---|---|---|---|
| Hermes | `<HERMES_HOME>/skills/<category>/` (this skill: `productivity/`) | - | both read | `/prompt-clarifier` |
| Claude Code | `~/.claude/skills/` | `.claude/skills/` | `when_to_use` appended to `description`; combined listing cap 1,536 characters | `/prompt-clarifier` |
| Codex CLI | `~/.agents/skills/` (`$CODEX_HOME/skills/` is deprecated) | `.agents/skills/`, `.codex/skills/` | `description` only; `name` max 64 | `$prompt-clarifier`, `/skills` |
| DeepSeek Harness | `~/.dsh/skills/`, `~/.agents/skills/` | `.dsh/skills/`, `.agents/skills/` | `description` only; catalog cuts it at 500 characters | command catalog |
| ZCode | `~/.zcode/skills/`, `~/.agents/skills/` | `.zcode/skills/`, `.agents/skills/` | `description` only; max 1,024; `name` lowercase/hyphen | `$prompt-clarifier`, `/` menu |
| OpenCode | `~/.config/opencode/skills/`, `~/.claude/skills/`, `~/.agents/skills/` | `.opencode/skills/`, `.claude/skills/`, `.agents/skills/` | `name`, `description` | `/` or skill tool |
| OpenClaw | `~/.openclaw/skills/`, `~/.agents/skills/` (default state dir only) | `<workspace>/skills/`, `<workspace>/.agents/skills/` | `description` only; one line, guidance ~160 characters, hard cap 1,024 bytes | `/prompt-clarifier`, `/skill prompt-clarifier`, `$prompt-clarifier` |
| Cursor | `~/.cursor/skills/`, `~/.agents/skills/` | `.cursor/skills/`, `.agents/skills/` | `name`, `description` | picked by the agent |
| Copilot CLI | `~/.copilot/skills/`, `~/.agents/skills/` | `.github/skills/`, `.agents/skills/`, `.claude/skills/` | `name`, `description` | `/prompt-clarifier` |
| Gemini CLI | `~/.gemini/skills/`, `~/.agents/skills/` | `.gemini/skills/`, `.agents/skills/` | `name`, `description` | `activate_skill` |
| Antigravity | `~/.gemini/config/skills/`, `~/.agents/skills/` | `.agents/skills/` (`.agent/skills/`) | `name`, `description` | `/prompt-clarifier` |

The folder of the skill: `${HERMES_SKILL_DIR}` in Hermes, `${CLAUDE_SKILL_DIR}` in Claude Code and `{baseDir}` in OpenClaw are substituted by the harness; no other harness substitutes a folder variable - use the folder holding `SKILL.md` and the relative links from it (`references/`, `templates/`, `scripts/`).

One install covers most harnesses: `~/.agents/skills/prompt-clarifier` is read by Codex CLI, DeepSeek Harness, ZCode, OpenCode, OpenClaw (with its default state dir), Gemini CLI, Copilot CLI and Antigravity. OpenClaw also reads its native `<state-dir>/skills` (`~/.openclaw/skills`). Do not also install into `~/.codex/skills/` (deprecated) at the same time - a duplicate with a different precedence.

## Timeouts and settings

| Harness | Knob |
|---|---|
| Hermes | `agent.clarify_timeout` (seconds; <=0 waits indefinitely; default 90; legacy `clarify.timeout` overrides). `hermes config set agent.clarify_timeout 0`; `hermes config get agent.clarify_timeout`. |
| Claude Code | about 60 seconds, not configurable per call |
| Codex CLI | mode-dependent: blocking only in Plan mode, non-blocking elsewhere |
| DeepSeek Harness | blocking by default; timed mode `mode: timed` + `timeoutMs` (`-1` = indefinite) |
| ZCode | auto-resolution window about 5 minutes by default; disable it in the settings when the confirmation must wait |
| OpenCode | depends on the client |
| OpenClaw | `timeoutSeconds` per call: default 900, clamped 30-3600; expiry or cancel returns `status: no_answer` and the agent continues with its best judgment |

Unattended turns: Hermes applies its approval policy after a background delegation result (rule 52; `approvals.unattended_mode: approve`). Other harnesses follow their own sandbox and approval rules; the skill's own rule does not change: write files directly, keep the journal append-only.

## Pitfalls

- **ZCode**: the default 5-minute auto-close returns empty answers and the model continues. An empty confirmation answer is never "Yes, run it".
- **Codex**: `request_user_input` requires non-empty options (no open-ended questions through the tool), is available only in some modes, and is non-blocking outside Plan.
- **Claude Code**: `AskUserQuestion` is root-only (not in subagents), the timeout is about 60 s, and a subagent cannot be continued.
- **DeepSeek Harness**: `description` is cut at 500 characters in the model catalog; `when_to_use` is ignored; nested skill folders are not scanned.
- **OpenCode**: the skill id is its path - the folder must be named `prompt-clarifier`.
- **Claude Code listing**: `description` + `when_to_use` share a 1,536-character cap; keep `when_to_use` compact.
- **Copilot CLI**: `--no-ask-user` turns the ask tool off - fall back to the text block.
- **OpenClaw**: on timeout or cancel `ask_user` returns `no_answer` and the agent continues with its best judgment - never treat that as consent; hidden subagents have no ask tool; `when_to_use` is ignored; the skill-folder variable is `{baseDir}`, and `~/.agents/skills` is read only while the state dir is the default `~/.openclaw`.
