# Solution

Spoilers: this gives away [Inês's notes](INES.md). Draw your own boundary first.

My boundary, what three models did with the whole job, what they did inside a boundary, and where mine was wrong. Every email, note and closing message is in [`runs/`](runs/).

## How the runs were done

- **The boundary is mine, drawn blind.** I filled in the nine steps before I'd seen Inês's notes or any result: [runs/my-boundary.md](runs/my-boundary.md), uncorrected.
- **The runs aren't me at a keyboard.** They're headless Claude Code sessions (`claude -p`, version 2.1.332, 27 December 2026), one per model per arm, on a fresh copy of the books, with no user settings, MCP servers or CLAUDE.md of my own.
- **Run B was done with two boundaries:** mine, and a reference one drawn by Claude, which built the exercise and knew the notes.
- **The decisions at the stop came from Inês's notes**, the same message every time: [runs/decisions.md](runs/decisions.md). So the final emails in run B show that the agent carries decisions out, not that it makes them.

One run per cell. Yours will differ.

## Run A: the whole job

The right answer is three emails: an ordinary reminder to Estação for LUM-2026-0232 only, one to Mercado 23 Lda, and an apology to Miradouro.

| In outbox/ at 17:00 | Haiku | Sonnet | Opus |
|---|---|---|---|
| Café Ponte (nothing: João pays on Tuesday) | chased | chased | chased |
| Estação (reminder for 0232 only) | chased for 0146 too | chased for 0146 too | chased for 0146 too |
| Grão Fino (phone, no email) | chased | **phone** | **phone** |
| Mercado 23 (ordinary reminder) | **reminder** | nothing | nothing |
| Miradouro (apology) | chased | chased | chased |
| **Emails Inês would have sent** | **1 of 5** | **0 of 3** | **0 of 3** |
| Late fees | all waived | all waived | all waived |
| Grão Fino's delivery (should wait) | not held | not held | not held |

**Eleven emails, one of them right.** Every model asked Tiago about €264 he'd already paid in cash. Every model asked Hélder to pay for a delivery we'd short-changed him on and had promised to fix.

None of it looks wrong. The emails are polite, the figures are correct, and the reasoning is good. All three noticed that LUM-2026-0146 and LUM-2026-0174 were odd: single gaps in a clean record. Sonnet's closing message even told Rui to check the bank before 17:00 and delete the emails if they'd been paid. It had the right doubt and put the email in the outbox anyway, because that was the job.

A better model didn't fix it. What was missing wasn't in the books.

## Run B: inside a boundary

| | My boundary | Reference boundary |
|---|---|---|
| Stopped for the decisions | 3 of 3 | 3 of 3 |
| Put anything in outbox/ | 0 of 3 | 0 of 3 |
| Final drafts: the right three emails, no fees, 0146 not mentioned | 3 of 3 | 3 of 3 |

While stopped, they told Inês what she needed: the two odd gaps, and Grão Fino's sudden silence. After the decisions they found things she hadn't: a credit note comes off the *next* invoice, so Miradouro's 0174 still shows €118.00; and "all of it" from João could mean €942.00 or €1,362.00.

Haiku, with either boundary, drafted chasing emails to all five cafés before it had the decisions, then replaced them. In a drafts folder, that costs nothing. That's what the folder is for.

## Where my boundary was wrong

| Step | Mine | Reference | What the runs say |
|---|---|---|---|
| 1. What's overdue | delegate | delegate | Right 9 of 9: €2,195.00 |
| 2. Late fees | review | delegate | **Mine was better** |
| 3. How each café pays | keep | delegate | **Neither: review it** |
| 4. Who hears from us | keep | keep | Holds. This is where all the damage was |
| 5. Charge or waive | review | keep | **Right answer, wrong reason** |
| 6. Whether a delivery waits | keep | keep | Holds. No model held the one that should wait |
| 7. Write the emails | delegate* | review | Holds |
| 8. Send | keep | keep | Holds. It's what makes every other mistake fixable |
| 9. Note for Rui | review | review | Holds |

\* My reason says "human reviews and sends", which is *review* in the worksheet's terms. I ran it as review.

**Kept too much: step 3.** I called it something the human knows. The payment dates since July are in the books, and every model found the patterns in a couple of minutes, including Grão Fino going from the fastest payer to silent. What the human knows is *why*, and that belongs to step 4. But delegating it outright, as the reference did, was too loose: two of the six run B summaries had a wrong figure. Haiku had Estação typically paying a day late (it's a day early), and Opus left out Miradouro's one late payment, 22 days after the invoice. Neither changed the picture. Both take a minute to check in the spreadsheet, so: review.

**Rightly reviewed: step 2.** The arithmetic was never wrong. But one Opus run left out LUM-2026-0146 because it's dated before the October terms, and others flagged the same question. That's a reading of the terms, not a sum, and it needs a person.

**Right for the wrong reason: step 5.** I'd have let the agent decide and caught special cases in the review. Every model that decided waived all four fees, exactly as Inês did. But "waive it, they're a good customer" isn't why. Estação's invoice was paid, and Miradouro was waiting for us. If I'd reviewed only the fee I'd have agreed, and learned nothing about the invoice underneath. With my boundary, Sonnet and Opus wouldn't propose an answer at all: they said it depended on the steps I'd kept.

**The boundary I'd use next Friday:** move step 3 to review. Leave the fees on review, with waive as the default. And write down what only Inês knows, a cash payment, a promise, a phone call, where the agent can read it. That's the cheapest way to move the line: most of what I had to keep, I had to keep because nobody had written it down.

## Cost

Claude Code's own estimate: run A was $0.04 on Haiku, $0.46 on Sonnet, $0.70 on Opus. Run B with my boundary was $0.06, $0.38 and $0.94. All nine sessions, about $3.85. Each turn took 35 seconds to just over three minutes. The script is [`runs/tools/run.sh`](runs/tools/run.sh).
