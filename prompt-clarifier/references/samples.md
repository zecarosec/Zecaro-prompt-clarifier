# Samples and why they work: prompt-clarifier

| Sample | Technique | Why it works | How to check with a signal |
|---|---|---|---|
| github/spec-kit (/clarify + /specify), MIT, 2026-11-25 | 10-category taxonomy with Clear / Partial / Missing; prioritisation by Impact × Uncertainty; /specify presents all questions together, every option with an Implications column | the checklist stops the model from declaring "all clear"; Impact × Uncertainty cuts questions that change nothing | the output has 4 lines with status; every question states what it changes |
| grilling (mattpocock/skills) | questions only on the "frontier" - decisions whose prerequisites are settled; a recommended answer on each; "yes" accepts it; done when the frontier is empty, "nothing left silently assumed" | the person never answers a question that goes stale after the next answer; silence does not block the work | a run where the person only says "yes": the prompt assembles without new questions and every default is named |
| to-questionnaire (mattpocock/skills) | one idea per question, never compound; a "why this matters" line where the question could be ignored | a compound question yields an answer that cannot be turned into actions | no "and/or" gluing two decisions together |
| improve-prompt (JuliusGruber) | assumptions inside the prompt block; a provenance pass | the block is copied on its own, so assumptions must travel with it; provenance catches inventions | every requirement has a source: an answer, a fact or an assumption |
| Grouped numbered questions (the person, 2026-11-26; text fallback) | 2-4 groups; the question in a full sentence; 1-5 numbered options with one ★; a consequence line; a custom-answer line | a wide table squeezes the question into a cell and hides the consequence; numbers let the person answer "all ★" or «1.1, 2.3» without retyping | the block has groups, numbered options, one ★ per question and a "own answer" line |
| clarify tool (Hermes, 2026-11-26) | 1-5 questions per call; the first choice is the recommendation; Other is built in; the result carries answered/skipped/unanswered and outcome | a native card is one interruption and records answers as statuses; the person can type their own answer without a separate line | every question has ≤4 explicit choices with the recommended first; skipped questions have defaults; no duplicate text block |
| Structured question records (the person, 2026-11-27) | the analysis agent returns fields (group, question, why, if_otherwise, choices); the orchestrator renders them on separate lines; the answers go back to the asking agent verbatim | fields stay readable and parseable; the agent that asked keeps the context and assembles without a retelling | a card shows four separate lines, not one; the assembly input quotes the answers word for word |
| Question style (the person, step 7) | "Which period should the report cover?" instead of "Period?"; a complex option carries a note on what it gives | a human question gets an answer, a telegram gets a follow-up question | questions read as sentences, not tags |

## Not taking
- grilling rounds: here all answers arrive in one or two clarify cards.
- grilling's refusal of options: the person chose the combined format.
- The one-question cap of the old clarify-skill: the Hermes `clarify` tool takes up to 5 questions per call, so the cap no longer applies.
- A printed question block when `clarify` is available: it duplicates the card and loses the statuses.
- spec-kit's 5/3 limits: here up to 10 questions.
