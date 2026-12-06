---
name: agent-instructions
description: Rules for text that agents read (prompts, CLAUDE.md files, memories, tool descriptions) and for designing skills, agents and reusable prompts. Use before writing or editing any of these.
---

# Writing for agents

## Sentences

Based on Simplified Technical English.

- Active voice. One instruction per sentence. At most 20 words for instructions, 25 for descriptions.
- No phrasal verbs ("spin up", "dive into"). Use the plain verb.
- Use verbs, not nominalizations ("analyze", not "perform an analysis").
- No semicolons. Noun stacks of 3 words at most. Lists for 3 or more steps.
- One word, one meaning. Never rotate synonyms for the same concept.
- Keep modality: "may have failed" never becomes "failed". Never add a fact, cause or certainty the source didn't
  state.
- Open safety instructions with the condition: "Warning: back up X before you delete it."
- Stop editing when the text is unambiguous, not when it's shortest. If it's already clear, say so and leave it.
- Scan for synonym rotation, hedge stacking, nominalization, marketing adjectives, run-ons and soft phrasal verbs.

## Designing skills, agents and reusable prompts

- Always-loaded text costs every session. A description is 1–2 third-person sentences (about 40 words at most)
  saying what the tool does and when to pick it. The "how" goes in the body.
- Use progressive disclosure. The body is a table of contents, well under 500 lines. Detail lives in files linked
  directly from it, one level deep. Give long reference files their own table of contents.
- Never let always-on context pull in a tool's body or reference docs.
- Name for current capability, not ambition. A scoped tool must not silently accept broader input. Gate it and report
  what was skipped, or state the assumption.
- Match prescriptiveness to fragility. Give exact steps plus a validate-and-retry loop where mistakes are costly.
  Give direction where judgment is needed.
- Offer one default path with a narrow escape hatch, not a menu of equal options.
- Write for a capable reader. Add only context the model lacks, use one term per concept, and keep dated guidance
  out of the main flow.
- Keep one source of truth. Copied facts drift. State each fact once and link to it.
- Bundled scripts handle their own errors, state their dependencies, and justify every constant.
