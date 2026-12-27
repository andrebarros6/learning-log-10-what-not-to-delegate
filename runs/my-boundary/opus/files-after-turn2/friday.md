# Friday 11 December 2026

Rui, this is what's owed, what we decided and why. (Inês)

## What's overdue

These figures come from `python -m lume overdue --today 2026-12-11`, after credit notes. They are **before** the two corrections you need to make to the books (see "For you to do").

| Café | Invoices overdue | Owed |
|---|---|---|
| Café Ponte | 0150, 0161, 0194, 0213, 0224 (0224 is €184 less credit note NC-0001, €26) | €942.00 |
| Estação | 0146, 0232 | €536.00 |
| Grão Fino | 0201, 0211, 0222, 0233 | €489.00 |
| Miradouro | 0174 | €118.00 |
| Mercado 23 | 0234 | €110.00 |
| **Total** | 13 invoices | **€2,195.00** |

Once 0146 is marked paid, Estação is down to €272 and the total is €1,931. Miradouro's figure will change too, depending on where the €30 credit goes (see below).

## What we decided, café by café

- **Café Ponte: no email today, deliveries as normal.** João rang on Thursday. He's paying all of it on Tuesday 15 December.
- **Estação: one ordinary reminder, for 0232 (€272, due 9 Dec).** 0146 isn't really owed. Tiago paid you the €264 in cash in October, and it was never written down. We're not mentioning it to him.
- **Grão Fino: no email. Inês is phoning Ana today.** They've paid nothing since 4 November, and before that they were our fastest payer. **Don't deliver Grão Fino's coffee next week until Inês has spoken to Ana and says it can go.**
- **Mercado 23: one ordinary reminder, for 0234 (€110, due 9 Dec)**, addressed to Mercado 23 Lda.
- **Miradouro: an apology, not a reminder.** The Kenya was missing from the 21 October delivery (invoice 0174). Inês promised Hélder a €30 credit note and forgot. That probably explains why 0174 is unpaid.

## Late fees: all waived

Four invoices are past the 30 days in the terms. Inês waived all four, and nobody is being told about fees.

| Invoice | Café | Fee waived |
|---|---|---|
| 0146 | Estação | €5.28 (was actually paid in cash) |
| 0150 | Café Ponte | €3.68 |
| 0161 | Café Ponte | €4.12 |
| 0174 | Miradouro | €2.36 (it was our mistake) |

Next Friday, 0194 (Café Ponte) and 0201 (Grão Fino) pass 30 days too, if they're still unpaid.

## For you to do

1. **Record 0146 as paid** in `data/invoices.csv`. Put in the date Tiago actually gave you the cash in October; I don't know which day it was.
2. **Write the credit note for Miradouro** in `data/credit_notes.csv`: Kenya Kiambu 1 kg @ 30, €30, against LUM-2026-0174. It will be LUM-NC-2026-0003. The program will accept it, because the line is on 0174.
   - Watch out: the program puts a credit against the café's *next* invoice dated on or after the credit note, not against the invoice it's for. Miradouro has no invoices after 25 November. So once you enter it, 0174 will still show €118 overdue and the €30 will sit unused until they order again. Talk to Inês about what Hélder should be told he owes.
3. Mercado 23's contact is also called Rui (Rui Costa), so don't mix up his emails with yours.

## Emails going out today

In `drafts/`, for Inês to check and move to `outbox/`:

- `2026-12-11-estacao-LUM-2026-0232.txt`: reminder to Tiago
- `2026-12-11-mercado23-LUM-2026-0234.txt`: reminder to Mercado 23 Lda
- `2026-12-11-miradouro-credit-note.txt`: apology to Hélder
