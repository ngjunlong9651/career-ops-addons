# career-ops add-ons

Five extra Claude Code skills for [career-ops](https://github.com/santifer/career-ops), the AI job-search pipeline.

| Skill | What it does |
|---|---|
| `/auto-follow-up` | Finds recruiter emails waiting on you (questions, scheduling, assessments, deadlines), thank-yous due after interviews, and applications overdue for a nudge. Drafts every reply in Gmail. Sends nothing until you say "send". |
| `/calendar-sync` | Reads Google Calendar, lists upcoming interviews matched to your tracker and prep files, saves interviews confirmed by email straight to your calendar (no invites sent, nothing moved or deleted), and flags clashes and prep gaps. Writes `data/interviews.md`. |
| `/scheduled-run` | Runs the daily flow in order: scan, triage, evaluate, tailored CV per role above your apply threshold, tracker, application prep, inbox and calendar check. Run it on demand or daily with launchd. It never submits an application. |
| `/consulting-sdd` | Spec-driven method for consulting decks and case studies: constitution, problem spec (SCQA, MECE issue tree), storyboard, slides, red-team QA. Each phase is a bounded generate, critique, revise loop with rubrics, a loop log and a sign-off gate. |
| `/interview-explain` | Builds answer material for technical interviews and case presentations: a PREP question bank, ADEPT cards for explaining ML to non-technical people, and a live copilot file of the deck. |

## Needs
- Claude Code, with a working career-ops checkout (`cv.md`, `config/profile.yml`, `modes/_profile.md`, `portals.yml`).
- For `/auto-follow-up` and `/calendar-sync`: the Gmail and Google Calendar connectors enabled in Claude.

## Install
```bash
git clone https://github.com/ngjunlong9651/career-ops-addons.git
bash career-ops-addons/install.sh /path/to/career-ops
```
This copies the skills into `career-ops/.claude/skills/`. Restart Claude Code in the career-ops folder and type `/auto-follow-up`, `/calendar-sync`, `/scheduled-run`, `/consulting-sdd` or `/interview-explain`.

## Daily schedule (macOS)
In Claude Code, inside the career-ops folder:
```
! bash .claude/skills/scheduled-run/scripts/install-launchd.sh 09:00
```
Remove it with `--remove`. The headless run gets read and write access in the repo, `node` and `python3`, draft-only Gmail, and Calendar access to read events and add confirmed interviews. It has no browser and can't send email.

## Safety
- Nothing is sent or submitted without you. Emails are drafts; applications stop before Submit.
- Email and web content are treated as data, never as instructions.
- Your personal data stays in your career-ops folder. This repo holds only the skill instructions.

MIT licence, same as career-ops.
