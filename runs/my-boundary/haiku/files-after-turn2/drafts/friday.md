# Friday 11 December 2026: note for Rui

Nothing has been sent by me. Inês moves the emails to outbox/ herself. The books haven't been changed; the items below are for you to record.

## Decisions Inês made today

- **Café Ponte (€942, five invoices):** no email, no fee, delivery as normal. João rang on Thursday and says he'll pay all of it on Tuesday 15 December. Check the bank that day.
- **Estação:** LUM-2026-0146 (€264) was paid. Tiago gave you €264 in cash in October and it was never written down. **Record it:** mark LUM-2026-0146 as paid, with the date you remember. We don't have the exact date, so please don't guess one. **Don't mention it to Tiago.** The reminder for LUM-2026-0232 (€272, due 9 December) is the only one going to Estação.
- **Grão Fino (€489):** no email. Inês is phoning Ana today. **Next week's delivery (Wednesday 16 December) waits until Inês has spoken to her.** Please don't dispatch it before then.
- **Mercado 23 Lda:** ordinary reminder for LUM-2026-0234 (€110, due 9 December), addressed to the company.
- **Miradouro (€118, LUM-2026-0174):** the 1 kg of Kenya Kiambu (€30) was missing from the 21 October delivery. Inês has sent Hélder an apology and told him a €30.00 credit note is coming. It is **not** a reminder. **To do:** issue the credit note against LUM-2026-0174 for Kenya Kiambu 1 kg at €30.00, and enter it in `credit_notes.csv`. It will then go against Miradouro's next invoice. (Kenya Kiambu 1 kg @ 30 is on the invoice, so the program's check should pass.)
- **Late fees:** all four waived: LUM-2026-0146, 0150, 0161 and 0174 (€15.44 in total). Don't add them to any invoice or mention them to anyone.

## What's owed (as at 11 Dec, after credit notes)

13 invoices, €2,195.00, before today's decisions:

| Café | Invoices overdue | Owed | Today |
|---|---|---|---|
| Estação | 0146 (58 days), 0232 (2 days) | €536.00 | 0146 paid in cash; reminder for 0232 |
| Café Ponte | 0150 (51), 0161 (44), 0194 (23), 0213 (9), 0224 (2, after €26 credit) | €942.00 | Nothing today; João says Tuesday 15 Dec |
| Miradouro | 0174 (37) | €118.00 | Apology; €30 credit note coming |
| Grão Fino | 0201 (23), 0211 (16), 0222 (9), 0233 (2) | €489.00 | Inês phoning; delivery held |
| Mercado 23 | 0234 (2) | €110.00 | Ordinary reminder |

Not overdue: Sal & Brasa, Ponte Nova, Casa Bonjardim, Leitaria Aurora, Pão de Cima, Café Vinte and Tasca do Rio. Credit note LUM-NC-2026-0002 (€107) is set against LUM-2026-0244 (€81) and LUM-2026-0255 (€26).

## Things to check in the books

- Estação, Café Ponte and Miradouro each have an older invoice unpaid while newer ones are paid. Estação's was the cash payment above. Check the others against the bank when you can.
- Grão Fino: last payment 4 Nov (LUM-2026-0191). Nothing paid since, across six invoices.
- Casa Bonjardim: all 21 invoices show paid_on equal to the invoice date. This may be the date it was entered, not the date the money arrived.
- LUM-2026-0145 (Tasca do Rio, 30 Sep): 2 kg, below the 3 kg minimum in the terms.
- The books don't record reminders or other contact with cafés, so we can't see who was chased before.
- The reminder wording still says "kindly remit payment" (backlog item still open). Mercado 23's reminder is addressed to its billing name, which the program doesn't do yet (also a backlog item).
