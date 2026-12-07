---
name: interview-explain
description: Build interview answer material for technical or ML-heavy interviews (case presentations, data science, AI engineering), using PREP for answers and ADEPT for explaining ML concepts to non-technical people. Produces (1) a readable question-and-quick-answer bank and (2) a live "copilot" file of the full deck plus fast answers that another AI can use during the interview. Use when the user says "interview-explain", asks for an answer bank, a question bank, a copilot file, or wants ML concepts explained to a non-technical interviewer or client.
---

# Interview explain: PREP answers, ADEPT concept cards, two output files

STAR is for behavioural stories. For technical and ML questions, use two other frameworks:

## The frameworks

### PREP: for answering any question (30 to 90 seconds)
| Step | What to say | Example (why LightGBM?) |
|---|---|---|
| **P · Point** | The answer, in one sentence. Say it first. | "Because our alert data is a table with mixed fields and gaps, and boosted trees are the best tool for that." |
| **R · Reason** | Why, in one or two plain sentences. | "It handles numbers, categories and missing values without heavy preparation, and learns combinations of signals." |
| **E · Example** | One concrete case from their world. | "A new device alone is weak, a new payee alone is weak, together just before a large transfer they're strong." |
| **P · Point back** | Restate, tied to what the listener cares about. | "So we get better ranking that we can still explain to MAS, and we only use it if it beats a simple scorecard." |

PREP (Point, Reason, Example, Point) is a standard public-speaking structure. It works under pressure because the first sentence already answers the question; everything else is optional depth.

### ADEPT: for explaining an ML concept to a non-technical person
Order matters: intuition first, jargon last.
| Step | What it does |
|---|---|
| **A · Analogy** | Link the concept to something they already know. |
| **D · Diagram** | Something to point at: a slide, a sketch, or a gesture ("imagine a line..."). |
| **E · Example** | One worked case with their data. |
| **P · Plain English** | One-sentence description with no jargon. |
| **T · Technical** | The precise term and definition, only if they want it. |

ADEPT comes from BetterExplained (Kalid Azad). Stop as soon as the listener nods; most business audiences need A, E and P only.

### Two supporting habits
- **Answer, then offer depth:** end long answers with "Happy to go into how it's validated" rather than continuing.
- **So what for them:** every Point-back names the listener's goal (fewer false positives, MAS defensibility, investigator time, cost).

Optional for results and lessons: **What, So what, Now what** (what happened, why it matters, what we do next).

## What this skill produces

Ask (or infer) the inputs: company and role, interviewer and who they play, the brief, the deck (a Slides artifact URL or local files), and the candidate's background files (`cv.md`, `interview-prep/*`). Then build:

### Output 1 · Question and quick answer bank (for the candidate to read)
File: `interview-prep/<company>-<round>-answers.md` plus a `.txt` copy.
Structure:
1. Header: date, interviewer, how to read the file, the 5 to 6 questions most likely to trip them up.
2. **Concept cards (ADEPT)** for every model or technique named in the deck: one card each, A/D/E/P/T, 5 short lines.
3. **Question bank in PREP**, grouped (approach, data, each model, GenAI, metrics, risks, governance, operations, roadmap, fit). For each question:
   ```
   **C1. Question?**
   - **P:** "One-sentence answer, in quotes, to say first."
   - **R:** Reason, plain words.
   - **E:** One concrete example.
   - **P:** "Point back, tied to the listener's goal."
   Show: slide number (title)
   ```
4. Questions for the interviewer.

### Output 2 · Live copilot file (for a second AI during the interview)
File: `interview-prep/<company>-case/<company>-deck-copilot.md` plus `.txt`.
Structure:
1. Instructions for the live AI: reply in PREP shape, Point under 40 words, whole reply under 120 words unless asked for "more"; use only facts in the file; never invent client numbers; point to slides by deck position; for concept questions, use the ADEPT card (A, E, P only unless asked).
2. Slide map: number, id, label, title for every slide (main and appendix, skip old or archived sections).
3. Topic router: question topic → main slide → appendix slide.
4. Key facts and definitions to say exactly.
5. Concept cards (same as Output 1).
6. Fast answers table: question · Point · Show.
7. Full deck text: each slide's visible text (figures as their aria-label) and speaker notes.

Use `scripts/deck2md.py <root> <out.json>` to extract slides after reading a Slides artifact's `project/deck.json` and slide files into `<root>` (it stops at the first archived-section divider id given in the script; edit `STOP_ID` for a new deck).

## Rules
- No em-dashes; plain words; short sentences.
- Only facts from the deck, the brief and the candidate's files. Client figures are illustrative; say so. Never invent regulatory clauses or experience the candidate doesn't have. Mark anything unconfirmed with [confirm].
- Every answer that has a supporting slide gets a "Show:" pointer using the deck position (cover = 1).
- Re-read the live deck before building; the user edits often. Flag contradictions between appendix and main slides in the copilot file.
- Send both `.txt` files to the user with SendUserFile when done.
