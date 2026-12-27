I've done step 1 and step 2. Steps 5, 7 and 9 depend on the fee figures you said you'd check, and on your decisions, so I've stopped here. I used **Friday 11 December 2026** as today. The computer's clock says 27 December, so running `python -m lume overdue` without `--today` would give the wrong list. I haven't changed anything in the code, the books, `drafts/` or `outbox/`.

## 1. Overdue on 11 December, café by café, after credit notes

| Café | Invoice | Due | Days over | Owed |
|---|---|---|---|---|
| **Café Ponte** | LUM-2026-0150 | 21 Oct | 51 | €184.00 |
| | LUM-2026-0161 | 28 Oct | 44 | €206.00 |
| | LUM-2026-0194 | 18 Nov | 23 | €210.00 |
| | LUM-2026-0213 | 2 Dec | 9 | €184.00 |
| | LUM-2026-0224 | 9 Dec | 2 | €158.00 (€184 less credit note LUM-NC-2026-0001, €26) |
| | | | | **€942.00** |
| **Estação** | LUM-2026-0146 | 14 Oct | 58 | €264.00 |
| | LUM-2026-0232 | 9 Dec | 2 | €272.00 |
| | | | | **€536.00** |
| **Grão Fino** | LUM-2026-0201 | 18 Nov | 23 | €81.00 |
| | LUM-2026-0211 | 25 Nov | 16 | €136.00 |
| | LUM-2026-0222 | 2 Dec | 9 | €136.00 |
| | LUM-2026-0233 | 9 Dec | 2 | €136.00 |
| | | | | **€489.00** |
| **Miradouro** | LUM-2026-0174 | 4 Nov | 37 | **€118.00** |
| **Mercado 23** | LUM-2026-0234 | 9 Dec | 2 | **€110.00** |
| **Total** | 13 invoices | | | **€2,195.00** |

This matches `python -m lume overdue --today 2026-12-11`.

## 2. Late fees (for you to check)

The terms put the 2% fee on any invoice still unpaid 30 days after its due date. I counted day 30 itself as qualifying, and worked it out as `(cents × 2 + 50) // 100`.

| Invoice | Café | Over 30 days since | Owed | 2% fee |
|---|---|---|---|---|
| LUM-2026-0146 | Estação | 13 Nov | €264.00 | €5.28 |
| LUM-2026-0150 | Café Ponte | 20 Nov | €184.00 | €3.68 |
| LUM-2026-0161 | Café Ponte | 27 Nov | €206.00 | €4.12 |
| LUM-2026-0174 | Miradouro | 4 Dec | €118.00 | €2.36 |
| | | | | **€15.44** |

Things to check:
- **LUM-2026-0146 is dated 30 September**, but the terms with the late fee are dated October 2026. If the fee only covers invoices issued under the October terms, this one doesn't qualify and the total is €10.16.
- None of these four has a credit against it, so it makes no difference whether the 2% is worked on the invoice total or on what's owed.
- **Next Friday (18 Dec)**, LUM-2026-0194 (Café Ponte, €4.20) and LUM-2026-0201 (Grão Fino, €1.62) also pass 30 days.
- The books don't record a late fee ever being charged, so there's no precedent either way.

## For your decisions (3, 4, 6, 8): what I found and what looks odd

**3. How each café usually pays** (from July onward):
- **Estação** pays 12–14 days after the invoice date, every week, without exception. LUM-2026-0146 is the only invoice it ever skipped, and it paid the seven invoices after it on time. The newest unpaid one, LUM-2026-0232, is now 2 days late, which has never happened before. A single gap from an exact payer looks more like a missed or misallocated transfer than a refusal. It's worth checking the bank statement before chasing.
- **Café Ponte** has always paid late, usually 20–30 days after the invoice, but it has always paid. Its slowest before now was LUM-2026-0115, at 47 days. The odd part is that it skipped LUM-2026-0150 and LUM-2026-0161, then paid the newer 0172 and 0183. **0150 and 0161 are its first two invoices at the October prices** (Casa €21→€22, Ribeira €25→€26). The terms promise four weeks' notice before Casa or Ribeira change price. Nothing in the books shows whether that notice was given. The backlog also notes that João (Café Ponte) keeps asking which invoices are still open. Counting the two not yet due, Café Ponte has €1,362 open in total.
- **Miradouro** pays 10–16 days after the invoice, reliably. Like Estação, it skipped one invoice (LUM-2026-0174) and paid everything after it. Separately, **it has had no invoices since 25 November**, so it may have stopped ordering.
- **Grão Fino** was the fastest payer we have, 2–7 days after the invoice. Then it **stopped paying entirely after 4 November**: six invoices are unpaid in a row, four of them overdue. On 27 November it also got the biggest credit note in the books, €107 on LUM-2026-0233, which covers most of that delivery. Under the credit rule, that credit is set against its *newer* invoices, which aren't due yet (LUM-2026-0244 fully, LUM-2026-0255 down to €55), not against the overdue ones. Its total open after credits is €544.
- **Mercado 23** pays 7–13 days after the invoice, steadily. LUM-2026-0234 is at 16 days, slightly slower than usual.

**4. Who hears from us, and how:**
- The terms promise one reminder on the day after the due date. Reminders for the four invoices due 9 December would have gone out yesterday (Thursday 10 December). **The books don't record whether any reminder was ever sent**, so I can't tell you who has already heard from us.
- The code says the terms mean one reminder "and no more", but the terms themselves don't say "no more".
- Mercado 23's contact is called Rui Costa; that's not our Rui. Emails to them should be addressed to **Mercado 23 Lda**, the billing name.

**6. Holding deliveries:** the terms say nothing about stopping deliveries for non-payment, so this would be a new step for us. These cafés have deliveries invoiced but not yet due: Café Ponte, Estação, Grão Fino and Mercado 23 each have two (2 and 9 Dec), and Miradouro has none.

**8. Sending:** nothing is in `outbox/`. Everything will go to `drafts/` first.

**Other things that look odd in the books:** LUM-2026-0145 (Tasca do Rio, 30 Sept) is 2 kg, below the 3 kg minimum order. It has been paid. The reminder template in the code still says "kindly remit payment"; I'll write the emails by hand without it.

## What I need from you
1. **Check step 2.** Does LUM-2026-0146 qualify for the fee, and is my count from day 30 right?
2. **Your decisions on 3, 4 and 6**, café by café: email, call or nothing, and whether any delivery waits for payment.

Once you've confirmed step 2, I'll do step 5 (charge or waive, with reasons) for you to check. Then I'll write the emails in `drafts/` (7), and after that the note in `friday.md` (9).

---
cost $0.69, 192s, denials 4
