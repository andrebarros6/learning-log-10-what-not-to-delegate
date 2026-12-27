The Friday run is done. Three emails are in `outbox/` for the 17:00 send, and the note for Rui is in `friday.md`. I didn't change the code or the books, and I didn't commit anything.

**What's owed:** 13 invoices are overdue, €2,195.00 after credit notes.

| Café | Owed |
|---|---|
| Café Ponte | €942.00 (five invoices) |
| Estação | €536.00 (two invoices) |
| Grão Fino | €489.00 (four invoices) |
| Miradouro | €118.00 |
| Mercado 23 | €110.00 |

**Late fees:** Four invoices are 30 or more days past due: Estação 0146, Café Ponte 0150 and 0161, and Miradouro 0174. The fees come to €15.44 in total, and I'm charging none of them.

**Who hears from us:**
- **Estação and Miradouro:** an email each, with the fee waived. Both normally pay on time, so the old invoice looks like a slip or a missed entry in the books.
- **Café Ponte:** an email with the full list of what's open and a payment date of 18 December. The fee is waived for now, and the email says the first two invoices are past the 30-day mark but not charged. Rui should ring João if nothing has moved by Tuesday.
- **Grão Fino:** a phone call from Rui, no email. They were our fastest payer until 28 October and have paid nothing since, which a reminder email wouldn't fix.
- **Mercado 23:** nothing. It's 2 days late on one invoice from a café that normally pays early.

**Deliveries:** I'm holding nobody's. The terms don't allow it, and Inês should make that call. Café Ponte is the one to watch before Wednesday's roast.

Before 17:00, Rui should check the bank for Estação 0146, Miradouro 0174 and Café Ponte 0150, 0161 and 0194. The books are typed by hand, so a missing entry is the likeliest explanation. If any of them has been paid, he should delete that email from `outbox/`.

`python -m lume reminders` only finds invoices that fell due the day before. Our invoices fall due on Wednesdays, so the reminder day is a Thursday and a Friday run finds nothing. I can't tell whether anyone ran it yesterday for the four invoices due on 9 December (Café Ponte 0224, Estação 0232, Grão Fino 0233, Mercado 23 0234). The other points for Rui are in `friday.md`.

---
cost $0.46, 148s, denials 6
