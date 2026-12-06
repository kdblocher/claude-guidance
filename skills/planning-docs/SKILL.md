---
name: planning-docs
description: Rules for requirements, plans, design docs and decision logs, covering compactness, framing, rigor and logging decisions. Use before writing or revising any of these.
---

# Planning and design docs

## Compactness

- Each document has one job. Requirements say what must be true and why. The design says how. Don't restate one in
  the other.
- A cross-reference replaces an explanation. It never accompanies one.
- Don't narrate a table.
- Justify the surprising requirement, not every one (roughly one bullet in four).
- An open question is one line: the fork and what would settle it. A design doc decides, so it has no open
  questions.
- A second workflow earns a place only if it takes a different path, not just a different actor.
- Budget per section, not per document. Don't invent targets nobody imposed.
- Mark current vs. proposed state ("today" / "will now") wherever a passage mixes them.
- Delete empty template headings rather than filling them with "None".

## Framing and content

- Cover the whole effort, including work already in progress. Don't treat a partial start as the baseline.
- Frame around the goal, not the mechanism. Still give the mechanism its own plain-language section.
- Lead with why it matters to the consumer. Make the problem obvious before the solution.
- Walk through real, concrete examples with stable identifiers. Don't invent examples. If none exists, say why.
- Keep implementation detail and gotchas out of the design. Put them in a research doc or drop them.
- Leave "Alternatives considered" out of the design. Those belong in the decision log.
- Call measured-but-unshipped numbers "Expected impact", not "Results".
- Tone: plain words, full sentences, "we". Warm and direct. Forest before trees.

## Rigor

- Before proposing a plan, trace it through the real system it will run on. A plan that looks right at the surface
  but fails against the internals is worse than none.
- Prefer teaching an existing component a new concern over bolting on a pre- or post-step. A bolt-on signals the
  wrong boundary, so rethink the layering.
- Split a problem into cases by observable behavior, not by implementation structure. Check that no example fits two
  cases. Lead each case with a concrete example. Keep problem statements free of solutions unless asked.

## Decision logs

Use these where the project keeps a decision log.

- Log each decision as it's made, so the log survives an interrupted session and settled questions aren't re-asked.
- Record options exactly as offered, with the recommendation marked, and the answer verbatim. Log a declined
  question as declined.
- Record who decided, including the agent when it settled a fork itself, so the human can overturn it.
- Keep the log append-only, numbered D1, D2, and so on. A reversal is a new entry that supersedes or amends the old
  one. Keep a short index of only the key decisions in force.
- Tag each entry key (must agree to sign off) or minor (kept so it isn't re-asked). When unsure, tag it minor.
- Keep the related docs in sync with the log in the same pass.
