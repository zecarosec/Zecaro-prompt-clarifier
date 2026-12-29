# Contributing

Issues and pull requests are welcome.

## Reporting a problem

Please include:

- OS and shell (PowerShell 5 / 7, bash);
- the harness and its version (Hermes Agent, Claude Code, Codex CLI, DeepSeek Harness, ZCode, ...);
- the skill version from the `version` field of `prompt-clarifier/SKILL.md`;
- the exact command and its output.

## Documentation

- English documents are the source of truth: `README.md` and `docs/*.md`.
- Translations live in `docs/<lang>/` for `ru`, `de`, `fr`, `es`, `it`; the index of sources and
  translations is `docs/translations.tsv`.
- After editing an English document, update all translations and run:

```bash
bash docs/docs-sync.sh --stamp README.md
bash docs/docs-sync.sh
```

`docs-sync.sh` compares the source sha256 and the structure (heading levels and the number of code
fences) against every translation; it must report 0 issues.

## Skill edits

- Rules live in `prompt-clarifier/references/rules.md`; when a defect becomes a rule, add the
  numbered row there and a row to `Errors that became rules` in `CHANGELOG.md`. Acceptance rules
  live in `prompt-clarifier/references/acceptance.md`; their change log (`Rules journal`) is in
  `CHANGELOG.md` too.
- Add an entry to `CHANGELOG.md` and bump the `version` field in `prompt-clarifier/SKILL.md`.
- Keep the skill text English; the person is answered in the language of their prompt.

## Before a pull request

```bash
bash docs/docs-sync.sh
for f in install/*.sh docs/*.sh; do bash -n "$f"; done
python3 -m py_compile prompt-clarifier/scripts/calendar.py
bash install/install.sh --to "$(mktemp -d)/skills" --data "$(mktemp -d)/data"
```
