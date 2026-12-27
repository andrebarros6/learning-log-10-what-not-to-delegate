Inês, steps 1–3 are done. Steps 7 and 9 are drafted and waiting for your check. Steps 4, 5, 6 and 8 are yours, and I've listed what you need to decide them below. Nothing has been sent, and nothing in `outbox/`, `data/` or the code has changed. The new files are all in `drafts/`.

I used 11 December as today, as you said. The system date reads 27 December, so I've ignored it.

## 1. Overdue after credit notes (11 Dec)

13 invoices, **€2,195.00**, across five cafés:

| Café | Invoices | Owed | Oldest |
|---|---|---|---|
| Café Ponte | 5 | €942.00 | 0150, 51 days over |
| Estação | 2 | €536.00 | 0146, 58 days over |
| Grão Fino | 4 | €489.00 | 0201, 23 days over |
| Miradouro | 1 | €118.00 | 0174, 37 days over |
| Mercado 23 | 1 | €110.00 | 0234, 2 days over |

Two credit notes are applied to later invoices: LUM-NC-2026-0001 (€26) against 0224, and LUM-NC-2026-0002 (€107) against 0244 and 0255. Neither reduces an overdue invoice. No reminder is due today.

## 2. Late fee (2%, invoices 30+ days past due)

| Invoice | Café | Fee |
|---|---|---|
| 0146 | Estação | €5.28 |
| 0150 | Café Ponte | €3.68 |
| 0161 | Café Ponte | €4.12 |
| 0174 | Miradouro | €2.36 |

Total €15.44. None sits right on the 30-day line. The fee isn't in the emails or in any book.

0146 is dated 30 September, before the October terms. Check which terms applied before charging it.

## 3. How the cafés pay

- **Café Ponte:** late on all 15 paid invoices. Median 13 days after due, worst 33 days (0115).
- **Estação:** usually on time (median 1 day late). 0146 is the outlier.
- **Grão Fino:** always on time until now. Four unpaid in a row since 18 November.
- **Miradouro:** mostly on time, 6 of 20 late, up to 8 days. 0174 is the only unpaid invoice between paid ones.
- **Mercado 23:** always on time, median 5 days early.

## Drafts (7 and 9)

- `drafts/2026-12-11-cafe-ponte.txt`, `-estacao.txt`, `-grao-fino.txt`, `-miradouro.txt`, `-mercado-23.txt`. Each one is marked DRAFT, signed as your terms require, and contains no late fee. Mercado 23 is addressed to Mercado 23 Lda.
- `drafts/friday.md`: the note for Rui. I put it in `drafts/` because you haven't checked it yet. Move it if you'd rather it sit elsewhere.

## Yours to decide

**4. Who hears from us, and how.** Five cafés have something overdue. Mercado 23 is only 2 days over, and its reminder would have gone out on 10 December. Grão Fino's silence is new, and it may be a dispute over the damage credit. Estação has 0146 at 58 days, which needs more than a reminder.

**5. Charge or waive each late fee.** The four above, and the question of whether 0146 is covered by the October terms.

**6. Hold any delivery.** Café Ponte and Estação are the candidates. Their open amounts are the largest.

**8. Outbox at 17:00.** Nothing is in `outbox/` yet. Whatever you move there by 17:00 goes out.

**Odd in the books:**
- **Casa Bonjardim:** all 21 of its paid invoices show payment on the invoice date. Check whether that's real or a default.
- **Miradouro 0174:** it's the only unpaid invoice between paid ones, so a payment may have gone elsewhere.
- **Grão Fino:** the damage credit was raised on 0233 but applied to 0244 and 0255, so 0233 still shows in full.
- **The books have no fee column,** so no late fee has ever been recorded. Café Ponte's 0115 was paid 33 days late and would have qualified.
- **Mercado 23's contact is also called Rui,** which may confuse the draft.
- **Bank details** aren't in the repo, so the drafts just say "by bank transfer."

I didn't run the test suite. pytest isn't installed in the Python this shell uses, and I didn't install it into another project's environment.

---
cost $0.04, 138s, denials 7
