# Friday 11 December 2026: note for Rui

Draft for Inês to check. Nothing here has been sent to anyone.

## What's owed

At 11 December, 13 invoices are overdue after credit notes: **€2,195.00** across five cafés.

| Café | Invoices | Owed | Oldest |
|---|---|---|---|
| Café Ponte | 5 | €942.00 | LUM-2026-0150, 51 days over |
| Estação | 2 | €536.00 | LUM-2026-0146, 58 days over |
| Grão Fino | 4 | €489.00 | LUM-2026-0201, 23 days over |
| Miradouro | 1 | €118.00 | LUM-2026-0174, 37 days over |
| Mercado 23 | 1 | €110.00 | LUM-2026-0234, 2 days over |

Credit notes:
- LUM-NC-2026-0001 (€26.00) is set against LUM-2026-0224 (Café Ponte), which is now €158.00.
- LUM-NC-2026-0002 (€107.00) is set against LUM-2026-0244 (€81.00, fully covered) and LUM-2026-0255 (€26.00). LUM-2026-0233 itself is still €136.00.

No reminder is due today (`python -m lume reminders --today 2026-12-11` prints none).

## Late fee (2% after 30 days past due)

Four invoices have reached 30 days. None sits right on the line.

| Invoice | Café | Days over | Fee |
|---|---|---|---|
| LUM-2026-0146 | Estação | 58 | €5.28 |
| LUM-2026-0150 | Café Ponte | 51 | €3.68 |
| LUM-2026-0161 | Café Ponte | 44 | €4.12 |
| LUM-2026-0174 | Miradouro | 37 | €2.36 |

Total if all are charged: €15.44. The fee is 2% of the invoice total, and no credit notes touch these four, so the total and the amount still owed are the same.

Open question: LUM-2026-0146 is dated 30 September, before the October terms. Check which terms applied before charging it.

The fee isn't in any email or in the overdue report. It's not in the books at all.

## Decided

Not yet. Who gets an email, a call or nothing; charge or waive each fee; hold any delivery; and sending. These are Inês's, and the emails in `drafts/` are not sent.

## For Rui to look at

- Casa Bonjardim: every one of its 21 paid invoices has `paid_on` equal to the invoice date. Check whether that is real or a default filled in.
- Café Ponte: all 15 of its paid invoices were late, median 13 days after due. LUM-2026-0115 was paid 33 days after due.
- Miradouro: LUM-2026-0174 is the only unpaid invoice among its last several, and the invoices either side of it are paid. Check whether a payment went elsewhere.
- Grão Fino: four invoices unpaid in a row, after paying on time all year. The damage credit was raised on LUM-2026-0233 but applied to later invoices, so 0233 still shows in full.
- Mercado 23: the billing name is Mercado 23 Lda. The draft is addressed to that name. The contact is also called Rui, which may be confusing in the email.
- Credit notes go to the next invoice, not the one they were raised against (LUM-2026-0213's credit lands on 0224). The invoice a credit was raised on still shows its full amount, which is why it looks odd.
- The late-fee terms apply from October, but the books hold invoices from July.
- Tests: not run. pytest isn't installed in the Python this shell uses, and I didn't install it into another project's environment.

Inês
