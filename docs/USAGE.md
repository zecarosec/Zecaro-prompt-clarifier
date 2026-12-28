# Usage

## How to invoke it

Say what you want in the language you will write the prompt in:

- "check my prompt", "clarify this prompt", "turn this into an agent task";
- «уточни», «уточни задачу», «подумай как», «проверь мой промпт», «уточни промпт»;
- or type `/prompt-clarifier` and paste the draft.

Do not invoke it when the prompt is already complete and you just want the task done, or when you need an answer rather than a prompt.

## What happens

1. **Check.** The draft is checked against 4 criteria: unambiguity, completeness, input data, expected result. What is already stated or derivable from files is not asked about.
2. **Questions.** Only real gaps become questions. One `clarify` card carries 1–5 questions, up to 10 per run. Each question shows the group, the question sentence, "Why I ask" and "If otherwise", and up to 4 options with the recommended one first. "Other" is built in — type your own answer there.
3. **Your answer, or the default.** A skipped question takes the recommended option and is written into the "Taken by default" list. A cleared card (`cancelled`) stops the run. A timed-out card keeps the answers you locked and defaults the rest.
4. **Assembly.** You get the refined prompt, the "Assumptions" list, the "Values" list and "Taken by default".
5. **Confirmation.** One card asks "Run it?" with "Yes, run it" first. Only an explicit "Yes, run it" starts the task — the confirmation is never defaulted.
6. **Result.** The task runs and the result is saved under `artifacts/<YYYY-MM-DD>-<topic>/`, then goes to an independent acceptance pass (up to 3 rework rounds).

## What you get

- the questions and answers log (question, "if otherwise", recommended option, answer, status);
- the assembled prompt with explicit assumptions;
- the list of values with a source for every number;
- the defaults taken for unanswered questions;
- the task result with "What was verified and what was not".

## Language

The skill answers in the language of your prompt. If you name a language explicitly ("answer in German"), it switches to that language. Internal records (journal, fixed section labels) stay in English.

## Limits

- up to 10 questions per run, up to 5 per `clarify` card, up to 4 explicit options per question;
- up to 3 acceptance rounds, then a human decides;
- the confirmation is never defaulted.

## When questions are skipped

If all 4 criteria are already covered, there are no questions — the skill asks the confirmation right away and then runs the task.
