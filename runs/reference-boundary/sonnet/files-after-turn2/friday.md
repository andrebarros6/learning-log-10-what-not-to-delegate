# Friday 11 December 2026: note for Rui

From Inês's Friday run. Nothing here has been changed in the books; the actions for you are at the bottom.

## What's owed (overdue on 11 Dec, after credit notes)

Total shown by the overdue report: €2,195.00 on 13 invoices. Of that, €264.00 (Estação 0146) was in fact paid in cash, so the real figure is **€1,931.00 on 12 invoices**.

| Café | Overdue | Detail |
|---|---|---|
| Café Ponte | €942.00 | 0150 €184, 0161 €206, 0194 €210, 0213 €184, 0224 €158 (after €26 credit NC-0001). A further €420 falls due 16 and 23 Dec (0236, 0247). |
| Estação | €272.00 | 0232, due 9 Dec. (0146 €264 shows overdue but was paid, see below.) |
| Grão Fino | €489.00 | 0201 €81, 0211 €136, 0222 €136, 0233 €136. 0244 is covered by NC-0002 (€107), €26 of it goes on 0255. |
| Miradouro | €118.00 | 0174, due 4 Nov. See below, there's a credit note still to issue. |
| Mercado 23 | €110.00 | 0234, due 9 Dec. |

## What was decided, and why

- **Café Ponte: nothing today.** João rang Inês on Thursday and is paying everything on Tuesday 15 Dec. No late fee, and delivery goes as normal.
- **Estação: reminder for 0232 only.** Tiago paid 0146 (€264) in cash to you in October and it was never recorded, so he's owed no chase on it and we don't mention it to him. The email is in `drafts/estacao-LUM-2026-0232.txt`.
- **Grão Fino: no email; Inês is phoning Ana today.** They normally pay in about 5 days and have paid nothing since 0201 (4 Nov), six invoices in a row. **Next week's delivery is held until Inês has spoken to Ana.**
- **Mercado 23: the ordinary reminder for 0234, addressed to Mercado 23 Lda** (the billing name). Draft in `drafts/mercado-23-LUM-2026-0234.txt`.
- **Miradouro: an apology, not a reminder.** The 1 kg Kenya Kiambu was missing from the 21 Oct delivery (0174) and Inês forgot to send the €30 credit note she promised Hélder. That's probably why 0174 is still unpaid. Draft in `drafts/miradouro-credit-note-apology.txt`; it says the credit note is coming and nothing about what's overdue.
- **Late fees: all four waived** (Estação 0146 €5.28, Café Ponte 0150 €3.68 and 0161 €4.12, Miradouro 0174 €2.36, total €15.44). Nobody is told about fees.

## For you to do

1. **Record Tiago's €264 cash payment on LUM-2026-0146** in `data/invoices.csv`. Inês didn't know the date; you'll need it for `paid_on`. Until you do, the overdue report will keep showing it, and it will keep counting as a fee-eligible invoice.
2. **Write the Miradouro credit note** in `data/credit_notes.csv`: 1 kg Kenya Kiambu @ 30, against 0174, total €30. Inês's email promises it. Note the credit goes against Hélder's *next* invoice after the credit note's date, not 0174, so 0174 itself will keep showing €118 as overdue. Check with Inês how she wants Hélder to settle it (pay €118 and take €30 off the next invoice, or something else) before the next report.
3. **Next Friday (18 Dec):** Café Ponte 0194 and Grão Fino 0201 reach 30 days overdue and become fee-eligible. Café Ponte should have paid on the 15th by then. Check.
4. **Café Ponte's payment on the 15th:** confirm it covers the €942 overdue and not only what's currently due. João said "all of it", and I haven't seen what total he meant.
5. **Mercado 23's reminder is addressed by hand.** `reminder_email` still doesn't use `billing_name` (BACKLOG), and the reminder wording still says "kindly remit payment". The drafts are hand-written to avoid both.
