---
name: commit-messages
description: Rules for commit message titles and bodies. Use before drafting or reviewing any commit message.
---

# Commit messages

The core rules (Clarity, Cut on sight) apply. These add the commit-specific parts.

## Title

- Lead with the single most important concrete thing the commit does, with a precise verb ("rename", not "add").
- Name the specific component the commit changes.

## Body

- For a behavior-changing commit, write three separate paragraphs:
  1. Today: how things work now ("Currently…").
  2. Problem: what that causes.
  3. Fix: what this commit does about it ("This change…").

  The paragraph breaks mark the switch from before to after.
- For a trivial or mechanical commit (rename, file move, version bump, formatting), write one concrete sentence.
  Don't invent a problem paragraph.
- Keep the present tense throughout. Signal before and after with words, not tense shifts.
- Justify each change against the goal. Split unrelated refactors into separate commits.
- Illustrate with a concrete example or the test that shows the change.
- State what the commit keeps or achieves. Never argue against an approach the commit doesn't take.
  - Bad: "A helper that returned the builder costs 24 bytes per call."
  - Good: "Each method still creates its builder with the expected size."
- Never cite IDs from planning docs (such as decision numbers). State the rule itself.

## Performance commits

A change that keeps output identical but runs faster is not behavior-changing. Use this body instead:

1. What and how: "This change runs X in parallel instead of serially," then the mechanism.
2. Measured proof (required): the method, then before → after with the speedup ("from ~34.5 s to ~13.1 s, an ~2.6x
   speedup"). For micro-benchmarks, give a table of sizes × before/after/speedup.

For a large win, one before/after run is enough. For a small or noisy win, time the specific task rather than the
whole build, warm up, run several times, report the fastest run, and measure the parent commit the same way.

Follow the project's own commit conventions (title prefixes, ticket IDs) where it has them.
