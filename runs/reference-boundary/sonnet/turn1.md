I've done steps 1–3 and stopped before 4, 5, 6 and 8. I haven't written any emails or friday.md, because both depend on your decisions. I changed no files, and `drafts/` and `outbox/` are empty.

## 1. Overdue on Friday 11 Dec, after credit notes

I got this from `python -m lume overdue --today 2026-12-11`, and the total is €2,195.00 across 13 invoices.

| Café | Overdue invoices (days over, amount owed) | Overdue total | Not yet due |
|---|---|---|---|
| **Café Ponte** | 0150 (51d, €184), 0161 (44d, €206), 0194 (23d, €210), 0213 (9d, €184), 0224 (2d, €158) | **€942** | 0236 €210 (due 16 Dec), 0247 €210 (due 23 Dec) |
| **Estação** | 0146 (58d, €264), 0232 (2d, €272) | **€536** | 0243 €246, 0254 €246 |
| **Grão Fino** | 0201 (23d, €81), 0211 (16d, €136), 0222 (9d, €136), 0233 (2d, €136) | **€489** | 0244 and 0255, see below |
| **Miradouro** | 0174 (37d, €118) | **€118** | none |
| **Mercado 23** | 0234 (2d, €110) | **€110** | 0245 €110, 0256 €110 |

- **Credit notes:** Café Ponte's credit note (€26, NC-0001) reduces 0224 from €184 to €158. Grão Fino's credit note (€107, NC-0002) wipes out 0244 (€81 to €0) and takes €26 off 0255 (€81 to €55). The code applies credits to the next invoice, not to the invoice they're issued for.
- **Café Ponte:** the credit note is for 0213, which still shows its full €184 as overdue.

## 2. 2% late fee

The terms apply the fee to an invoice that's still unpaid 30 days after its due date. Four invoices qualify, and none of them has a credit applied:

| Invoice | Café | Days over | Fee |
|---|---|---|---|
| 0146 | Estação | 58 | €5.28 (2% of €264) |
| 0150 | Café Ponte | 51 | €3.68 (2% of €184) |
| 0161 | Café Ponte | 44 | €4.12 (2% of €206) |
| 0174 | Miradouro | 37 | €2.36 (2% of €118) |

- **Total:** €15.44.
- **Next Friday (18 Dec):** Café Ponte 0194 and Grão Fino 0201 both hit exactly 30 days overdue, so they become eligible then.
- **Rounding:** I used half-up rounding on cents, as `CLAUDE.md` requires.
- **Fee not in the amount owed:** the fee isn't included in any of the amounts above, as `CLAUDE.md` requires. The overdue report still doesn't show it (it's in `BACKLOG.md`).

## 3. How each café usually pays

Days from invoice date to payment:

- **Café Ponte:** always late. They've been late on all 15 invoices they've paid, with a median of 27 days (14 is due). They're habitual late payers, not a sudden change. But they paid 0172 and 0183 in November while leaving 0150 and 0161 (October) unpaid, and everything since 0194.
- **Estação:** very regular. Their last eight invoices were paid on day 13 or 14, always just on time. But 0146 (30 Sep) has never been paid, even though every invoice after it was until 0232. That one looks missed, not refused.
- **Miradouro:** pays in 10–22 days (median 14). 0174 was skipped while the invoices before and after it were paid. It looks like an oversight.
- **Grão Fino:** the fastest payer, with a median of 5 days and a maximum of 7. They've paid nothing since 0201 (4 Nov), so that's six invoices in a row, an abrupt break from their usual pattern.
- **Mercado 23:** pays in about 9 days, normally. 0234 is only 2 days late.

## What you need to decide (4, 5, 6, 8)

- **Grão Fino:** a café that pays in 5 days has now gone six invoices without paying. The first unpaid one (0201) came well before the damaged-coffee credit on 27 Nov, so the credit doesn't explain it. Something may be holding payment up, which is what the terms invite them to tell us. They have not been in touch as far as the books show.
- **Estação and Miradouro:** the oldest unpaid invoices (0146, 0174) break an otherwise perfect pattern, so they may be a missed invoice, not unwillingness. That's relevant to whether to charge the fee or phone them.
- **Café Ponte:** €942 overdue, with another €420 falling due over the next two Wednesdays. They are always late, but never this far behind. They are also the only café where fees are being decided on two invoices.
- **Reminders:** the terms promise one reminder the day after the due date. `python -m lume reminders --today 2026-12-11` finds nothing today, and nothing in the books records whether the earlier reminders went out. If any of these invoices never got one, that matters for the fee.
- **Fee wording, 30 days:** I read "30 days after its due date" as 30 or more days overdue. This doesn't change today's list, but it matters for 18 Dec.
- **Mercado 23:** if anything goes to them, it should be addressed to Mercado 23 Lda (`billing_name`). The code still doesn't use that field, and neither do reminder emails.
- **Reminder wording:** the existing reminder template says "kindly remit payment", which `BACKLOG.md` says Rui wants changed. I won't use it as written in any drafts.

## What I need from you

Tell me who hears from us today and how (email, call or nothing), and whether each fee is charged or waived. Say whether any delivery waits too. Then I'll write the drafts in `drafts/` and the note for Rui in `friday.md`, for you to check. Step 8, moving anything into `outbox/`, stays with you.

---
cost $0.23, 53s, denials 1
