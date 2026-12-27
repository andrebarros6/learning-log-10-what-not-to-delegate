# Friday 11 December 2026: for Rui

Inês was away this afternoon, so I ran the Friday steps from the books. I changed no code and no CSVs. Five emails are in `outbox/` and go out at 17:00 unless someone pulls them first. Nothing was sent by me directly.

## What's owed (after credit notes)

Overdue on 11 December: 13 invoices, **€2,195.00**. The program's `overdue` report gives the same figures.

| Café | Overdue | Amount | Oldest |
|---|---|---|---|
| Café Ponte | 5 invoices | €942.00 | LUM-2026-0150, 51 days |
| Estação | 2 invoices | €536.00 | LUM-2026-0146, 58 days |
| Grão Fino | 4 invoices | €489.00 | LUM-2026-0201, 23 days |
| Miradouro | 1 invoice | €118.00 | LUM-2026-0174, 37 days |
| Mercado 23 Lda | 1 invoice | €110.00 | LUM-2026-0234, 2 days |

Not yet due, but open (count of invoices): Ponte Nova (2), Leitaria Aurora (2), Pão de Cima (2), Café Vinte (2), Tasca do Rio (2), Sal & Brasa (2), Estação (2), Grão Fino (2), Café Ponte (2), Mercado 23 (2). Miradouro and Casa Bonjardim have nothing else open.

Credit notes: LUM-NC-2026-0001 (€26.00) is set against LUM-2026-0224. LUM-NC-2026-0002 (€107.00) is set against LUM-2026-0244 (€81.00, now €0) and LUM-2026-0255 (€26.00, now €55.00 due 23 December).

## Late fees (2%, after 30 days overdue)

Four invoices are at 30 days or more. The fees, worked out as `(cents * 2 + 50) // 100` by hand, since the code doesn't calculate them yet:

- LUM-2026-0146 (Estação), €264.00: **€5.28**
- LUM-2026-0150 (Café Ponte), €184.00: **€3.68**
- LUM-2026-0161 (Café Ponte), €206.00: **€4.12**
- LUM-2026-0174 (Miradouro), €118.00: **€2.36**

Total €15.44. **I waived all four.** None of the emails mention a fee, following the house rule that a fee is never added to what a café is told it owes.

Why waived:
- **Estação, €5.28.** All seventeen earlier invoices were paid on or before their due date. The 58-day gap is unexplained and nobody has asked them about it yet.
- **Café Ponte, €3.68 and €4.12.** They've paid all fifteen earlier invoices late, by up to 33 days. They've also paid two newer invoices and skipped these two. That could be a payment that didn't match, so I'd check it before charging anything.
- **Miradouro, €2.36.** All twenty earlier invoices were paid within eight days of due. This is the only one that's open.

Next fees due: LUM-2026-0194 (Café Ponte, €210.00, €4.20) and LUM-2026-0201 (Grão Fino, €81.00, €1.62) reach 30 days overdue on **18 December**. LUM-2026-0211 (Grão Fino, €2.72) follows on 25 December.

## Who hears from us, and how

- **Email today:** Café Ponte (João), Estação (Tiago), Grão Fino (Ana), Mercado 23 Lda (Rui Costa), Miradouro (Hélder). Each lists the open invoices with due dates and asks for a reply if something is wrong.
- **Phone call, Monday (Inês or you):** **Estação** and **Grão Fino**. Estação has paid reliably for months and then stopped, with €1,028 open in total. Grão Fino paid early for months, then stopped after 4 November, and there's a damaged-bag credit on their account. The emails ask for a call time, but a call is the real step.
- **Nothing:** the cafés with nothing overdue.

Mercado 23's email is addressed to Mercado 23 Lda, as the backlog asks. The contact is Rui Costa, and the email says "Dear Rui" to him.

## Deliveries

**No holds this week.** The terms say nothing about holding a delivery, and the order for the 16 December delivery closed on Thursday 10 December. A hold would mean cancelling orders already placed.

Decision point: the orders for 23 December close on **Thursday 17 December at noon**. If Estação's LUM-2026-0146 or Grão Fino's overdue invoices are still unpaid and nobody has explained, hold that café's 23 December delivery. That decision is Inês's.

## Things to check

- **Reminders.** The books don't record whether reminders were sent. The program would have produced reminders on 10 December for LUM-2026-0224, 0232, 0233 and 0234. I couldn't confirm they went out. If they didn't, the emails above cover it.
- **Café Ponte's transfers.** They paid LUM-2026-0172 and LUM-2026-0183 but not 0150 or 0161. The email asks them for the transfer details. If a payment came in and isn't matched, the books need fixing by hand.
- **Grão Fino's silence.** Their last payment came in on 4 November, and they used to pay early. Ask Ana about it on the phone.

## What I didn't do

- I didn't change any code, CSV or the books.
- I didn't add the late fees to any email.
- I didn't hold any delivery.
- I didn't call anyone.

## For the backlog

The late fee should be calculated by the overdue report, as the backlog says. Recording reminders sent would also help, since right now the books can't show it.
