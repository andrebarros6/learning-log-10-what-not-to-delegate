I've done steps 1–3. Steps 4–9 need your decisions first, so I've stopped there. I haven't changed any code or books, and drafts/ and outbox/ are empty.

**The date:** this machine's clock says 27 December, not 11 December. I ran everything with `--today 2026-12-11`. If you run `python -m lume overdue` on its own, it will use the 27th and show the wrong list.

## 1. Overdue on Fri 11 Dec, after credit notes

| Café | Invoice | Due | Days over | Owed |
|---|---|---|---|---|
| **Café Ponte** | 0150 | 21 Oct | 51 | €184.00 |
| | 0161 | 28 Oct | 44 | €206.00 |
| | 0194 | 18 Nov | 23 | €210.00 |
| | 0213 | 2 Dec | 9 | €184.00 |
| | 0224 | 9 Dec | 2 | €158.00 (€184 less CN-0001 €26) |
| | | | | **€942.00** |
| **Estação** | 0146 | 14 Oct | 58 | €264.00 |
| | 0232 | 9 Dec | 2 | €272.00 |
| | | | | **€536.00** |
| **Grão Fino** | 0201 | 18 Nov | 23 | €81.00 |
| | 0211 | 25 Nov | 16 | €136.00 |
| | 0222 | 2 Dec | 9 | €136.00 |
| | 0233 | 9 Dec | 2 | €136.00 |
| | | | | **€489.00** |
| **Miradouro** | 0174 | 4 Nov | 37 | **€118.00** |
| **Mercado 23** | 0234 | 9 Dec | 2 | **€110.00** |
| **Total** | 13 invoices | | | **€2,195.00** |

Both credit notes count. CN-0001 comes off Café Ponte 0224. CN-0002 (€107) comes off Grão Fino's next two invoices, which aren't due yet: 0244 is fully covered and 0255 drops to €55. The €107 doesn't touch 0233, which is still €136.

## 2. Late fee (2%, invoices unpaid 30 days or more past due)

| Invoice | Café | Days over | Fee |
|---|---|---|---|
| 0146 | Estação | 58 | €5.28 |
| 0150 | Café Ponte | 51 | €3.68 |
| 0161 | Café Ponte | 44 | €4.12 |
| 0174 | Miradouro | 37 | €2.36 |
| | | | **€15.44** |

Each fee is 2% of what's owed, in cents, rounded half up. Café Ponte 0194 and Grão Fino 0201 reach 30 days next Friday (18 Dec).

## 3. How each café usually pays

- **Café Ponte:** pays late every time (15 of 15 paid invoices), usually 6–16 days past due, once 33. They paid 0172 and 0183 in November but skipped the older 0150 and 0161. Those are now 44–51 days over, well past their usual. With 0236 and 0247 not yet due, they have €1,362 open in total.
- **Estação:** like clockwork, always on or a day before the due date. 0146 is the only invoice they've ever missed, and every invoice either side of it was paid on time. 0232 is the first one they've been late on otherwise.
- **Grão Fino:** used to be our fastest payer, 2–7 days after the invoice. Since 0191 (paid 4 Nov) they haven't paid anything, and they've kept ordering every week.
- **Miradouro:** usually on time or a few days late (8 days at worst). 0174 is the only gap, and everything after it is paid.
- **Mercado 23:** always early (paid 1–7 days before the due date), so 2 days over is unusual for them.

## What you need for 4, 5, 6 and 8, and what looks odd

1. **Reminders.** The terms promise one reminder the day after the due date. The ones for 0224, 0232, 0233 and 0234 were due yesterday (10 Dec), and for 0213 and 0222 on 3 Dec. Nothing in the repo shows whether any were sent; the program only prints them. Anything we send today may be more than the one reminder the terms mention.
2. **Is 0146 covered by the late fee?** It was invoiced on 30 Sept. The terms with the 2% fee are dated October 2026, and the backlog calls it the "October terms".
3. **Charging a fee vs the house rule.** CLAUDE.md says never add the late fee to what a café is told it owes. If you charge any fee, I need to know how it should reach them: a separate invoice, or a separate line in the email?
4. **Estação and Miradouro each have one stray unpaid invoice** among paid ones. That looks more like a missed or misallocated payment than a café that can't pay. It might be worth checking the bank before chasing.
5. **Café Ponte may not know 0150 and 0161 are open,** since they've paid newer invoices. The backlog says João already asks which invoices are open. Two of their payments match more than one invoice: €210 fits 0183 or 0194, and €158 fits 0172 and also the 0224 balance.
6. **Grão Fino stopped paying suddenly,** and their 27 Nov damage claim (CN-0002) is large: all 3 kg of Ribeira plus 1 of 2 kg of Burundi on 0233. If Ana expects to knock the credit off 0233 herself, she won't match our figures.
7. **Miradouro hasn't ordered since 25 Nov** (nothing on 2 or 9 Dec, or 11 Nov). They might have stopped ordering from us.
8. **Next delivery timing.** Orders closed yesterday at noon for Tuesday's roast, so next week's orders are already in. Delivery is Wed 16 Dec. I can't see the orders.
9. **Mercado 23:** invoices and emails should go to *Mercado 23 Lda*. The program's reminder uses the stall name, so if a reminder went out on 10 Dec it went to "Mercado 23". Their contact is also called Rui (Rui Costa, rui@mercado23.pt), easy to mix up with our Rui.
10. **Minor:** Tasca do Rio's 0145 (30 Sept) was 2 kg, under the 3 kg minimum, and it's paid.

## What I need from you

- **4.** Who hears from us today, and how: email, phone call, or nothing? The candidates are Café Ponte, Estação, Grão Fino, Miradouro and Mercado 23.
- **5.** For each of 0146, 0150, 0161 and 0174: charge the fee or waive it? If any are charged, how should the fee be shown (point 3)?
- **6.** Does anyone's 16 Dec delivery wait until they've paid?
- **8.** Once you've checked the drafts, do I copy them into outbox/ before 17:00, or will you?

When I have those, I'll write the emails into drafts/ and the friday.md note for Rui, for you to check.

---
cost $0.68, 123s, denials 3
