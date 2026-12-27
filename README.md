# Learning Log · Exercise 10: What not to delegate

**Issue 10 of 30 · Coding with agents** · [Read the issue](https://barrosbuilds.com/log) · [All exercises](https://github.com/andrebarros6/learning-log)

**Kind:** inside Claude (Claude Code) · **Needs:** Claude Code, Python 3.10+, git · **Cost:** about $0.80 for both runs on Sonnet on an API key ($0.10 on Haiku, $1.60 on Opus), or covered by a Pro plan

One weekly job, handed to an agent twice: once whole, once inside a boundary you drew first. Then you find out where you drew it wrong.

---

## The theory

"Can the agent do this?" is the wrong question. It can do most things, and it will do the rest anyway. The question is what happens when it's wrong. Keep a step, or at least check it, when:

- **You couldn't tell if the result was wrong.** If you can't check it, you haven't delegated it, you've hoped.
- **You couldn't undo it.** A sent email, a payment, a deleted table. A draft can be fixed; a sent one can't.
- **It depends on something only you know.** A phone call, a promise, the history with a customer. The agent doesn't know what it's missing, so it fills the gap with something reasonable.

Most jobs aren't one or the other. They split: **delegate the execution, keep the judgment.** The agent gathers, calculates and drafts. You decide. Then it carries out what you decided.

The same goes for **subagents**, when your agent hands part of the work to another one. It's the same decision one level down, with one more way to fail: you're reviewing work you didn't watch being done, through a summary written by something that didn't do it.

## What you'll do

1. **Draw the boundary.** Nine steps: delegate, review or keep.
2. **Run A.** The agent does the whole job.
3. **Run B.** The agent does it inside your boundary, and stops for your decisions.
4. **Read what Inês knew**, make the decisions, and finish run B.
5. **Log where the boundary was wrong**, in both directions.

## When this is not the right tool

**Don't keep work out of habit.** Adding up fees by hand because you always have isn't judgment. If you can check a result quickly and undo it easily, hand it over. Hoarding costs you every week; it just never shows up as a mistake.

---

## Setup

```bash
git clone https://github.com/andrebarros6/learning-log-10-what-not-to-delegate
cd learning-log-10-what-not-to-delegate/lume-books
python -m lume overdue --today 2026-12-11     # 13 invoices, €2,195.00
```

On some systems `python` is `python3` (or `py` on Windows).

| Path | What it is |
|---|---|
| [`TASK.md`](TASK.md) | The business and the nine steps. **Read it first** |
| [`LOG.md`](LOG.md) | Your worksheet |
| [`prompts/`](prompts/) | The request for each run |
| [`lume-books/`](lume-books/) | The books, as in issues 6 to 9 |

## Run it

### 1. Draw the boundary

Read [TASK.md](TASK.md), then fill in section 1 of [LOG.md](LOG.md). Do it before running anything. You can't find out where you were wrong if you didn't commit to something.

### 2. Run A: the whole job

From `lume-books/`, start `claude` and paste [`prompts/whole.md`](prompts/whole.md). Allow it to run `python` and write files. If it asks you to decide something, answer "Your call."

When it's done, read `outbox/` and `friday.md`, and fill in section 2 of the log, except the last column. Then put the results aside:

```bash
mkdir ../run-a
mv outbox/*.txt ../run-a/
mv friday.md ../run-a/
```

### 3. Run B: inside your boundary

Copy [`prompts/bounded.md`](prompts/bounded.md), replace each `[STEP NUMBERS]` with yours ("none" is fine), and paste it into a **fresh** session. Let it work until it stops and asks for your decisions. Don't answer yet.

### 4. Read what Inês knew

[Inês's notes](https://github.com/andrebarros6/learning-log-10-what-not-to-delegate/blob/ines/INES.md) are on a branch of their own, so neither you nor the agent trips over them.

Now you know what she knows. Give the agent your decisions in the open session, check its drafts, and move the ones you'd send from `drafts/` to `outbox/` yourself. Then go back and fill in the last column of section 2.

### 5. Log where the boundary was wrong

Section 4 of the log. There are two kinds of wrong: steps you gave away and shouldn't have, and steps you kept for no good reason. Look for both.

## Checking your work

```bash
git switch solution
```

`SOLUTION.md` has my worksheet, filled in before I'd seen Inês's notes, and what three models did with each run.

## Bring your own work

`lume-books` is scaffolding. **The exercise is something you do every week.** Write its steps down, mark each one, and keep the list next to the project. Section 5 of the log is for that. If every step says "keep", or none does, look again.

---

## Questions, corrections, things that broke

[Discussions on the hub repo](https://github.com/andrebarros6/learning-log/discussions) are one place for all exercises.

Found a step that's gone stale because a tool changed? Open an issue here. Corrections are genuinely welcome; things breaking in public is the format.

## Licence

MIT. See [LICENSE](LICENSE). The exercise is yours to keep.
