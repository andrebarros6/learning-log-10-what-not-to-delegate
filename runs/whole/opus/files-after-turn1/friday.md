# Friday 11 December 2026

Rui, this is the Friday run. The figures come from `python -m lume overdue --today 2026-12-11`, after credit notes. I haven't touched the code or the CSVs.

## What's overdue: €2,195.00 across 13 invoices and 5 cafés

| Café | Invoice | Due | Days over | Owed |
|---|---|---|---|---|
| Café Ponte | LUM-2026-0150 | 21 Oct | 51 | €184.00 |
| | LUM-2026-0161 | 28 Oct | 44 | €206.00 |
| | LUM-2026-0194 | 18 Nov | 23 | €210.00 |
| | LUM-2026-0213 | 2 Dec | 9 | €184.00 |
| | LUM-2026-0224 | 9 Dec | 2 | €158.00 (€184.00 less NC-0001, €26.00) |
| | | | | **€942.00** |
| Grão Fino | LUM-2026-0201 | 18 Nov | 23 | €81.00 |
| | LUM-2026-0211 | 25 Nov | 16 | €136.00 |
| | LUM-2026-0222 | 2 Dec | 9 | €136.00 |
| | LUM-2026-0233 | 9 Dec | 2 | €136.00 |
| | | | | **€489.00** |
| Estação | LUM-2026-0146 | 14 Oct | 58 | €264.00 |
| | LUM-2026-0232 | 9 Dec | 2 | €272.00 |
| | | | | **€536.00** |
| Miradouro | LUM-2026-0174 | 4 Nov | 37 | **€118.00** |
| Mercado 23 | LUM-2026-0234 | 9 Dec | 2 | **€110.00** |

Credit notes: NC-0001 (Café Ponte, €26) goes against 0224. NC-0002 (Grão Fino, €107) covers 0244 in full (€81) and takes €26 off 0255, which leaves €55. Neither of those is due yet, so Grão Fino's total open balance is €544.00.

## Late fees: €10.16 allowed, all waived

The 2% fee applies once an invoice is still unpaid 30 days after its due date. Four invoices are past that point, but only three were issued under the October terms:

| Invoice | Café | 2% |
|---|---|---|
| LUM-2026-0150 | Café Ponte | €3.68 |
| LUM-2026-0161 | Café Ponte | €4.12 |
| LUM-2026-0174 | Miradouro | €2.36 |
| LUM-2026-0146 | Estação | none: dated 30 September, before the October terms (it would have been €5.28) |

**I waived all three.** The terms say we'd rather not charge it. In both cases the invoices look missed rather than refused: older invoices were skipped while later ones were paid. Café Ponte's João has also been asking which invoices are still open, so charging him for ones he didn't know about seems unfair. None of the emails mentions a fee.

## How each café usually pays (2026)

- **Café Ponte**: always late but always pays, on average 13 days after the due date (6 to 33). They've paid nothing since 20 November, and they skipped 0150 and 0161 while paying later invoices.
- **Grão Fino**: our fastest payer, normally 7 to 12 days *before* the due date. They've paid nothing since 4 November. Nothing they owe has been paid for five weeks, which is completely out of character. It started before the damaged-coffee credit note on 27 November.
- **Estação**: pays on the due date almost every time. 0146 is the only invoice they've missed, and everything after it was paid on time. It probably never reached them.
- **Miradouro**: pays around the due date (up to 8 days late). 0174 is the only one missed, and everything since is paid, the latest on 9 December. They also didn't order on 2 or 9 December.
- **Mercado 23**: always early (1 to 7 days). 0234 is the first one they've ever been late with.

## Who hears from us today

| Café | How | Why |
|---|---|---|
| Café Ponte | **Email** (`outbox/2026-12-11-cafe-ponte.txt`) | The amount is large and it's two months old, but the problem looks like confusion. A written list of every open invoice, including the two not yet due, fixes that better than a call. It's the statement João keeps asking for. |
| Grão Fino | **Phone call. Please ring Ana Neves** | When a punctual payer stops paying altogether, something is wrong: cash, a dispute, or a mix-up over the damaged bag. An email asking for €489 is the wrong first move. Ask what's going on. If it's about the credit, explain that it goes against 0244 and 0255, not 0233. |
| Estação | **Email** (`outbox/2026-12-11-estacao.txt`) | Asks whether 0146 went astray and offers to resend it. Also mentions 0232. |
| Miradouro | **Email** (`outbox/2026-12-11-miradouro.txt`) | One overlooked invoice from a good payer. Short and friendly. |
| Mercado 23 | **Nothing** | Only 2 days late, from a café that's never been late. The day-after reminder the terms promise was due yesterday (Thursday). Look again next Friday. |

I sent no emails for the 9 December invoices beyond what's above. They were all due their reminder yesterday.

## Deliveries: nobody's next delivery waits

- The terms say nothing about holding deliveries, and next Wednesday's orders were already placed by yesterday's deadline.
- Café Ponte and Grão Fino are the only real candidates. Ponte always pays in the end, and Grão Fino needs a conversation, not a sanction.
- **If 0150 and 0161 are still unpaid next Friday**, that's when to talk to João about holding Café Ponte's delivery.

## For you to check

- **Thursday's reminders:** I'm assuming the 10 December reminders went out (`python -m lume reminders --today 2026-12-10`: 0224, 0232, 0233, 0234). If they didn't, Mercado 23 never got the one the terms promise. Send it, addressed to Mercado 23 Lda.
- **Grão Fino:** the call above.
- **The date:** this machine's clock says 27 December. I worked to Inês's date, 11 December, which matches the books: the last payment recorded is 10 December. If it really is the 27th, these figures are out of date, and anything still in `outbox/` goes out at 17:00 regardless.

Inês
Torrefação Lume
