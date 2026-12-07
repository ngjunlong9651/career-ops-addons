---
name: consulting-sdd
description: Spec-driven development for consulting deliverables (problem statements, case studies, slide decks). Runs gated phases (constitution, problem spec, storyboard, slides, final QA), each as a bounded generate-critique-revise loop with files as memory and a human sign-off between phases. Use when the user wants to turn a client brief or case study into a deck, or says "consulting SDD", "case study", "storyboard", or "/consulting-sdd".
---

# Consulting SDD: spec-driven development for decks, with engineered loops

The idea is the same as spec-driven development for code: never jump from a messy brief straight to slides. Lock the *why* and the *logic* in small markdown files first, because fixing a storyline in a 40-line file takes seconds and fixing a 15-slide deck takes hours.

What this adds on top of plain SDD is **loop engineering**: every phase is a bounded loop with a separate critic, measurable exit criteria, a log, and a stop rule. The human signs off between phases, not inside every loop.

## Where the files live

One folder per engagement: `<engagement>/sdd/` (for interview cases, `interview-prep/<company>-case/sdd/`). Copy the templates from this skill's `templates/` folder on first run. Files, in order:

| File | Phase | What it locks |
|---|---|---|
| `00-constitution.md` | 0 | Audience, objective, constraints, style rules. Changes rarely. |
| `01-problem-spec.md` | 1 | SCQA, issue tree, hypotheses, assumptions, open questions, evidence ledger |
| `02-storyboard.md` | 2 | One row per slide: action title, so-what, evidence, visual, time, issue-tree link |
| `03-slides/` or the deck itself | 3 | Slide copy, visuals, speaker notes, one slide at a time |
| `04-qa.md` | 4 | Red-team findings, rehearsal timings, final fixes |
| `loop-log.md` | all | Every loop iteration: version, score, issues, changes, decision |

Files are the memory. Chat is not. Each new session starts by reading `loop-log.md` and the latest phase file.

## The phases and their gates

| Phase | Generate | Critique with | Exit when | Human gate |
|---|---|---|---|---|
| 0 Constitution | Fill `00-constitution.md` from the brief and the user | `rubrics/constitution.md` | Every field filled or marked "assumed" | User confirms audience and objective |
| 1 Problem spec | SCQA, MECE issue tree, hypotheses, evidence ledger | `rubrics/problem-spec.md` | Rubric all pass, no open question that blocks the storyline | **Sign-off: "spec locked"** |
| 2 Storyboard | Dot-dash outline, one row per slide | `rubrics/storyboard.md` | Titles read as a story alone; time fits; every brief requirement mapped | **Sign-off: "storyboard locked"** |
| 3 Slides | One slide per loop, from its storyboard row | `rubrics/slide.md` | Slide passes rubric and renders without overflow | Batch review every 3 to 4 slides |
| 4 Final QA | Red-team as each audience persona, timed rehearsal | `rubrics/final-qa.md` | No severity-1 issue left; rehearsal within time | **Sign-off: "ship"** |

Do not start a phase until the previous gate is signed off. If the user asks to skip ahead, say which gate is open and what it costs to skip it, then do what they decide.

## Loop engineering rules (apply in every phase)

1. **Bounded loop: generate, critique, revise.** At most 3 iterations per artifact per phase. After 3, stop and escalate to the user with the remaining issues. Never loop silently.
2. **Separate the critic from the author.** Critique in a distinct pass, in a named persona (for example "Head of Financial Crime", "Chief Data Officer", "engagement partner"), scoring against the phase rubric. The critic lists issues; it does not rewrite.
3. **Checks before judgement.** Run the cheap, deterministic checks first (word counts, slide count against time, every number has a source, every brief requirement mapped, no title over 15 words), then the judgement checks (is it insightful, is it MECE, would this audience care).
4. **Measurable exit criteria.** Each rubric item is pass or fail with a reason. "Looks good" is not an exit. The loop exits when every must-have item passes.
5. **Log every iteration** in `loop-log.md`: phase, artifact, iteration number, failed items, what changed, decision (revise, exit, escalate). Keep it terse.
6. **Small batches.** One slide per loop in phase 3. One section of the issue tree at a time in phase 1 if the problem is large.
7. **Traceability.** Every slide maps to a storyboard row, every row to an issue-tree branch, every branch to a question in the spec. Orphans get cut or justified.
8. **Fix upstream first (backpropagation).** If a later phase exposes a flaw in an earlier file (a missing branch, a wrong assumption), stop, fix the earlier file, log it, then regenerate only what depends on it.
9. **Evidence ledger, no invented facts.** Every number on a slide sits in the ledger in `01-problem-spec.md` with its source, date and credibility tier (A primary or regulator, B reputable secondary, C vendor or self-reported). Tier C numbers carry a caveat. A number with no source is removed, not softened.
10. **Stagnation rule.** If the same rubric item fails twice in a row, do not try a third variation of the same fix. Change approach or ask the user, because the problem is usually upstream (rule 8).
11. **Timebox.** State the time budget per phase at the start (the constitution holds it). If a phase overruns, say so and propose what to cut.

## How to run it

- `/consulting-sdd start <brief or file>`: create the folder, copy templates, run phase 0, then phase 1. Ask the clarifying questions that the problem spec's "open questions" section raises, in one batch, before closing phase 1.
- `/consulting-sdd next`: run the next phase's loop up to its gate, then stop and ask for sign-off.
- `/consulting-sdd loop <artifact>`: run one more critique and revise loop on a named artifact.
- `/consulting-sdd status`: summarise the current phase, open gate, and the last 5 log entries.
- `/consulting-sdd red-team`: phase 4 only; critique the deck as each persona in the constitution.

When building slides in a Slides artifact, follow that artifact type's own instructions for files and publishing. This skill only decides what goes on each slide.

## Writing standards (defaults; the constitution can override)

- Pyramid principle: the answer first, then the support.
- Action titles: a full sentence stating the insight, at most 15 words. A reader who sees only the titles should get the whole story.
- One idea per slide. Numbers need a unit, a date and a source.
- Plain words. No buzzwords ("synergy", "leverage", "unlock", "best-in-class").
- Speaker notes are the spoken script, timed in seconds.
