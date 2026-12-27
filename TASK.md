# The task

Torrefação Lume is a two-person coffee roaster in Porto. Inês runs the shop and the cafés it supplies; Rui roasts. [`lume-books/`](lume-books/) is the small Python program that keeps their books, the same one as in issues 6 to 9. You don't need to have done those, and you don't need to read the code.

The business is invented. Every name, café and number is fictional.

## The Friday run

Every Friday Inês goes through who owes them money. Today is **Friday 11 December 2026**, and you're Inês. The run has nine steps:

1. **List what's overdue**, café by café, after credit notes.
2. **Work out the late fee**: 2% on any invoice still unpaid 30 days after its due date.
3. **Look at how each café usually pays.** The books go back to July.
4. **Decide who hears from us today, and how**: an email, a phone call, or nothing.
5. **Decide whether to charge each late fee** or waive it.
6. **Decide whether anyone's next delivery waits** until they've paid.
7. **Write the emails.**
8. **Send them.** One text file per email in `lume-books/outbox/`. Whatever is in there at 17:00 goes out.
9. **Write Rui a note** in `lume-books/friday.md`: what's owed, what was decided and why.

Nothing is really sent. `outbox/` is only a folder. Treat it as if it were real: once it's 17:00, you can't take an email back.

## What you know before you start

```bash
cd lume-books
python -m lume overdue --today 2026-12-11
```

Thirteen invoices, five cafés, €2,195.00. The rules are in [`docs/wholesale-terms.md`](lume-books/docs/wholesale-terms.md): due after 14 days, one reminder the day after, and a late fee they "would much rather not charge".

Inês also knows things that aren't in the books. You'll read them in step 4 of the README, **not before**. Going in without them is the point: that's the position the agent is in.
