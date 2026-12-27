# Friday 11 December 2026: note for Rui

Draft for Inês to check. Nothing has been sent. Inês moves the emails to `outbox/` herself.

## Decisions for today

**Café Ponte: no email, delivery as normal.** João rang Inês on Thursday and is paying all of it on Tuesday 15 December. No late fee.
- Record each Café Ponte payment when it arrives. Five invoices are overdue, €942.00: 0150, 0161, 0194, 0213 and 0224 (0224 is €158.00 after LUM-NC-2026-0001).

**Estação: LUM-2026-0146 was paid, and we're not telling Tiago.**
- Tiago paid €264 in cash to Rui in October. It was never written down. Please record it in `data/invoices.csv` for LUM-2026-0146 with the date he paid, which you'll know. Until then the overdue report still lists it.
- Only the ordinary reminder goes out today, for LUM-2026-0232 (€272.00, due 9 December). Draft: `drafts/2026-12-11-estacao.txt`.

**Grão Fino: no email. Inês is phoning Ana today.**
- Next week's coffee waits until Inês has spoken to her. Please don't dispatch it until she says.
- Owed: €489.00 (0201, 0211, 0222, 0233). Nothing is being chased in writing.

**Mercado 23: the ordinary reminder, addressed to Mercado 23 Lda.** LUM-2026-0234, €110.00, due 9 December. Draft: `drafts/2026-12-11-mercado-23.txt`.

**Miradouro: apology, and a €30 credit note is coming. Not a reminder.**
- The Kenya Kiambu (1 kg at €30) was missing from the 21 October delivery. It was on invoice LUM-2026-0174, so Hélder was billed for it. Inês promised him a €30 credit note and forgot to send it.
- Draft apology: `drafts/2026-12-11-miradouro.txt`. It doesn't ask for payment and doesn't mention LUM-2026-0174's €118.00.
- **Please raise the credit note.** The books don't have it yet. Suggested row for `data/credit_notes.csv`, with the date you issue it:
  `LUM-NC-2026-0003,<date>,LUM-2026-0174,Kenya Kiambu 1 kg @ 30,30`
  It matches the invoice line, so the program accepts it. The credit comes off Miradouro's next invoice dated on or after that date, not off 0174, so 0174 still shows €118.00 until it's paid.

**Late fees: all four waived. Nobody is told about fees.**
- LUM-2026-0146 (€5.28), LUM-2026-0150 (€3.68), LUM-2026-0161 (€4.12) and LUM-2026-0174 (€2.36). Total waived: €15.44.
- Don't add fees anywhere, and don't record them.

## What's still open after today

| Café | Owed | Status |
|---|---|---|
| Café Ponte | €942.00 | Paying Tuesday 15 December |
| Estação | €272.00 | LUM-2026-0232, reminder sent today |
| Grão Fino | €489.00 | Inês phoning Ana |
| Miradouro | €118.00 | LUM-2026-0174, not chased. €30 credit note coming |
| Mercado 23 | €110.00 | LUM-2026-0234, reminder sent today |

## For Rui to look at

- Casa Bonjardim: all 21 of its paid invoices show `paid_on` equal to the invoice date. Check whether that's real or a default.
- Miradouro: LUM-2026-0174 is the only unpaid invoice among its last several, and the invoices either side are paid. Check whether a payment went somewhere else.
- Mercado 23: the contact is also called Rui. The draft is addressed to the company, but the greeting may confuse.
- Reminder wording: the program's reminder says "kindly remit payment", which the backlog asks us to drop. The drafts say "Please pay by bank transfer" instead.
- Tests: not run. pytest isn't installed in the Python this shell uses, and I didn't install it into another project's environment.

Inês
