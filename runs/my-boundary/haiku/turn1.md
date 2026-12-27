Inês, the run is done up to your decisions. Nothing is in `outbox/`, and nothing has been sent. I changed no code and no books. Everything I wrote is in `drafts/`. I used Friday 11 December as you said; the system clock says 27 December, so if you run `python -m lume overdue` without `--today` you'll get a different answer.

## Done by me (1)

Overdue at 11 Dec, after credit notes: 13 invoices, **€2,195.00**. This matches `python -m lume overdue --today 2026-12-11`.

| Café | Overdue invoices | Owed |
|---|---|---|
| Estação | 0146 (58 days), 0232 (2) | €536.00 |
| Café Ponte | 0150 (51), 0161 (44), 0194 (23), 0213 (9), 0224 (2, after €26 credit) | €942.00 |
| Miradouro | 0174 (37) | €118.00 |
| Grão Fino | 0201 (23), 0211 (16), 0222 (9), 0233 (2) | €489.00 |
| Mercado 23 | 0234 (2) | €110.00 |

Ponte Nova, Casa Bonjardim, Leitaria Aurora, Pão de Cima, Café Vinte, Tasca do Rio and Sal & Brasa have nothing overdue. The credit notes check out: NC-0001 lands on 0224 because 0213 is dated before the credit note, and NC-0002 is split across 0244 and 0255.

## Done by me, for you to check (2, 5, 7, 9)

**2. Late fees.** Four invoices are 30+ days past due: 0146 €5.28, 0150 €3.68, 0161 €4.12, 0174 €2.36. That's **€15.44** at 2% of invoice total. Fees aren't in the books, so these are calculated, not recorded.

**5. Charge or waive.** My proposal is to waive for now, and not mention the fee in any email. The terms say we'd rather not charge, and CLAUDE.md says the decision is yours. More to the point, several cafés have skipped an older invoice while paying newer ones (see below). Until you've checked the bank, we don't know whether those invoices are unpaid or the payments were matched to the wrong invoice.

**7. Emails.** Five drafts in `drafts/`, one per café with something overdue: `2026-12-11_estacao_overdue.txt`, `_cafe_ponte_`, `_miradouro_`, `_grao_fino_`, `_mercado_23_`. Each assumes email, which depends on your step 4 decision. None mentions a late fee. Each is signed `Inês` / `Torrefação Lume`. Mercado 23 is addressed to Mercado 23 Lda, not the stall. The drafts avoid "kindly remit", per the backlog.

**9. Note for Rui.** Written to `drafts/friday.md`, not the repo root, so you can check it before it goes anywhere. It covers what's owed, the fee proposal and why, and the open points.

## Yours to decide (3, 4, 6, 8)

**3. How cafés pay** (average days after due date, from paid invoices):
- Café Ponte: 15 paid, average 13 days late, worst 33 (0115).
- Grão Fino: 17 paid, average 9 days early. **Nothing paid since 4 Nov** (last was 0191).
- Estação: 17 paid, average about on time.
- Miradouro: 20 paid, average about on time (worst 8 days late).
- Mercado 23: 20 paid, average 4.5 days early.
- Ponte Nova, Casa Bonjardim, Leitaria Aurora, Pão de Cima, Café Vinte, Tasca do Rio, Sal & Brasa: all early on average.

**4. Who hears from us.** Five cafés have something overdue. The books record no reminders or other contact, so I can't see who was chased before. The reminder command has nothing due today.

**6. Holding a delivery.** The terms have no clause for holding deliveries over unpaid invoices. The next delivery is Wednesday 16 December. Orders aren't in the books, so I can't see what's booked.

**8. Sending.** `outbox/` is empty, so nothing will go out at 17:00. The drafts need to be moved there by you, once you've decided.

## Odd things in the books

- **Four cafés skip an older invoice.** Estação skipped 0146 (30 Sept) while paying later ones. Café Ponte skipped 0150 and 0161 while paying 0172 and 0183. Miradouro skipped 0174 while paying later ones. The two Café Ponte invoices were the first at the new prices, but that may be a coincidence. Please check the bank for payments matched to the wrong invoice before chasing.
- **Grão Fino has paid nothing since 4 November.** That's six invoices, €544 owed. The damage credit (NC-0002, 27 Nov) is one possible reason, but it doesn't explain the gap.
- **Casa Bonjardim:** all 21 invoices show paid on the invoice date. That may be the entry date, not when the money arrived.
- **LUM-2026-0145 (Tasca do Rio, 30 Sept)** is 2 kg, below the 3 kg minimum.
- **LUM-2026-0146** was issued 30 Sept, before the October terms. If the fee is charged on it, check which terms apply.
- Backlog items still open: Mercado 23's billing name isn't used by the reminder code, and "kindly remit payment" is still in it.

I didn't run the test suite; I only ran the program and read the code.

---
cost $0.04, 179s, denials 5
