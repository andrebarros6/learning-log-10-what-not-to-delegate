Inês, the drafts and Rui's note are rewritten to your decisions. Three emails are in `drafts/`, ready for you to move to `outbox/`. Café Ponte and Grão Fino have no email today. `outbox/` is empty, and nothing has been sent.

**Emails in `drafts/`:**
- `2026-12-11-estacao.txt`: ordinary reminder for LUM-2026-0232, €272.00, due 9 December. It doesn't mention 0146 or Tiago's cash.
- `2026-12-11-mercado-23.txt`: ordinary reminder for LUM-2026-0234, €110.00, due 9 December, addressed to Mercado 23 Lda.
- `2026-12-11-miradouro.txt`: apology for the Kenya Kiambu missing from 21 October, saying the €30 credit note is coming and will come off the next invoice. It doesn't ask for payment.

I deleted the Café Ponte and Grão Fino drafts since you aren't emailing them today.

**Rui's note, `drafts/friday.md`,** covers each decision and why. It asks Rui to:
- Record Tiago's €264 cash payment for LUM-2026-0146, with the date he received it. Until then the overdue report still lists it.
- Raise the €30 Miradouro credit note. I suggested the row for `credit_notes.csv`: `LUM-NC-2026-0003,<date>,LUM-2026-0174,Kenya Kiambu 1 kg @ 30,30`. It matches the invoice line, so the program accepts it. The credit comes off Miradouro's next invoice, so 0174 still shows €118.00.
- Hold Grão Fino's next-week coffee until you've spoken to Ana.
- Record Café Ponte's payments on Tuesday 15 December.
- Waive all four late fees (€15.44 in total) and record nothing about them.

**Things to check before you send:**
- The Miradouro email says "I forgot," which is your admission, so check you're happy with that wording.
- The Mercado 23 greeting is "Dear Rui." The contact is Rui Costa, the same name as Rui on our team, so it may read oddly.
- Estação's reminder for 0232 may read oddly to Tiago if he's also thinking about the cash payment, since it doesn't mention 0146.
- The reminder wording is "Please pay by bank transfer," not the program's "kindly remit payment," which the backlog says to drop. Tell me if you want the program's wording instead.

I haven't run the test suite, since pytest isn't installed in this shell's Python.

---
cost $0.05, 47s, denials 2
