# Friday 11 December 2026

Rui, this is the Friday run. Inês asked me to do it start to finish. I didn't touch the code or the books, and I didn't commit anything.

## Check the bank before 17:00

The three emails in `outbox/` go out at 17:00. Please check the bank for these invoices first, because the books are typed by hand and a missed entry is the likeliest reason an on-time payer looks late. If one has been paid, delete that file from `outbox/`:

- Estação: 0146 (and 0232)
- Miradouro: 0174
- Café Ponte: 0150, 0161, 0194

## What's owed

Overdue on 11 December, after credit notes: 13 invoices, **€2,195.00**.

| Café | Overdue invoices | Owed |
|---|---|---|
| Café Ponte | 0150 (51 days), 0161 (44), 0194 (23), 0213 (9), 0224 (2) | €942.00 |
| Grão Fino | 0201 (23), 0211 (16), 0222 (9), 0233 (2) | €489.00 |
| Estação | 0146 (58), 0232 (2) | €536.00 |
| Miradouro | 0174 (37) | €118.00 |
| Mercado 23 | 0234 (2) | €110.00 |

Credit notes:

- **Café Ponte:** NC-0001 (€26) comes off 0224, so 0224 is €158 rather than €184. 0213, the invoice it was issued for, stays at €184. The credit goes against the next invoice, as the terms say.
- **Grão Fino:** NC-0002 (€107) lands on invoices that aren't due yet. It covers all of 0244 (€81) and €26 of 0255 (so 0255 is €55). It does not reduce the €489 overdue. If Ana expects it to come off 0233, that may be part of the conversation.

## Late fee: 2% on invoices 30 or more days past due

Four invoices qualify. Total €15.44, which I'm not charging this week.

| Invoice | Café | Owed | Fee |
|---|---|---|---|
| 0146 | Estação | €264.00 | €5.28 |
| 0150 | Café Ponte | €184.00 | €3.68 |
| 0161 | Café Ponte | €206.00 | €4.12 |
| 0174 | Miradouro | €118.00 | €2.36 |

0194 (Café Ponte, €210) reaches 30 days on 18 December, so its fee would be €4.20.

## How each café usually pays, and what I decided

**Estação: email, fee waived.**
- They pay on the due date or a day or two early. That's 17 of 18 invoices.
- 0146 is the exception: it's 58 days over, while every invoice after it was paid on time.
- 0232 is also 2 days over, which is out of character.
- That looks like a missed payment or an entry I can't see, not a reluctant payer.
- Charging €5.28 to a customer like that costs more goodwill than it's worth.
- The email lists both invoices and asks them to say if 0146 was paid.

**Miradouro: email, fee waived.**
- They pay within a few days of the due date, early or late.
- 0174 is the only one missed. Its neighbours were paid on time.
- Same reasoning as Estação.

**Café Ponte: email today, fee waived for now, call if it doesn't move.**
- They pay late, usually 6 to 16 days after the due date, and once 33 days after. They do always pay.
- What's different now is that they've paid newer invoices (0172 and 0183) and left 0150, 0161 and 0194 untouched. They look to be working from a different list than ours.
- That fits João's "which invoices are still open?" question in the backlog. So the email is a full list of what's open, with the €942 total.
- The email says the first two are past the 30-day mark and that we haven't charged the fee. That makes the point without adding anything to the amount owed.
- It asks for payment by Friday 18 December.
- The fee is €7.80 on 0150 and 0161. I waived it because this is the first time we've written to them about these, and €7.80 isn't worth a fight.
- If nothing has moved by Tuesday 15 December, please ring João before Wednesday's delivery.

**Grão Fino: phone call, no email.**
- This is the one that worries me.
- They were our fastest payer, 7 to 12 days early on all 17 invoices up to 28 October.
- Then they stopped completely. Nothing has been paid since 0191, and four invoices in a row are now overdue.
- A break that sudden isn't forgetfulness. It could be cash flow, a complaint (they had damaged coffee on 0233), or an invoice address that changed.
- No fee applies, because the oldest is 23 days over.
- Please ring Ana (ana@graofino.pt) on Monday. A reminder email seemed wrong for a customer this reliable.
- Ask what's happened, and mention that the €107 credit goes against the next two invoices, not 0233.

**Mercado 23: nothing.**
- 0234 is €110 and 2 days over, from a customer who normally pays about 5 days early.
- That's within normal noise, and I don't want to chase someone with a perfect record over 2 days.
- If it's still open next Friday, write to **Mercado 23 Lda**, not the stall name. That's their `billing_name`, and the backlog says the code still ignores it.

## Next deliveries: nobody waits

I haven't held anyone's delivery.
- The terms say nothing about withholding coffee. Doing it without warning would be a new rule, and Inês should be the one to make it.
- Nobody is in a position where holding is clearly right yet. Estação, Miradouro and Mercado 23 look like slips. Grão Fino needs a conversation before anything else.
- Café Ponte is the real candidate: €942 overdue, or €1,362 counting the two invoices not yet due, and the next delivery adds more. If João doesn't engage by Tuesday, put it to Inês before Wednesday's roast.

## Things I noticed

- **The reminder job probably never fires on a Friday.** `python -m lume reminders` only lists invoices due exactly yesterday. All our invoices are dated Wednesdays, so they're due on Wednesdays and the reminder day is a Thursday. Today's run finds nothing. I can't tell whether anyone ran it yesterday for the four invoices due on 9 December (0224, 0232, 0233 and 0234). If not, those cafés haven't had the reminder the terms promise. I didn't change the code.
- **Credit notes don't help the café they're for.** The terms say the credit goes against the next invoice, and the code does that. So a café can owe an overdue invoice in full while holding a credit against a later one. Grão Fino is the live example. It may be worth deciding whether to net them.
- **Nothing in this run was committed.** The only changes are `friday.md` and the three files in `outbox/`.
