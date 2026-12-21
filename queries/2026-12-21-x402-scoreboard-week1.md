# Agent payments scoreboard, week 1: x402, past 7 days

Post: AgentRails, scheduled in X for Dec 21, 2026, 7:18 AM ET (12:18 UTC), with image. Image: `queries/img/2026-12-21-x402-scoreboard.png`.

First weekly scoreboard. From this week on the scoreboard uses x402scan's fixed **Past 7 Days** window, not the 30-day default, so consecutive weeks don't overlap. No week-over-week figure this week. Comparisons start Dec 28.

## Pull

| Source | Read time (UTC) | Window |
|---|---|---|
| x402scan.com home, Overall Stats, Past 7 Days, all chains | Dec 21, ~07:45 | Rolling 7 days ending read time |
| x402scan.com/all, All Sellers, Past 7 Days, all chains, every page (4,751 sellers), sorted by total amount | Dec 21, 07:50 | Same |

All Sellers covers known and unknown servers (every address that received x402 transfers), not only the Bazaar-listed or curated services. Amounts are USDC with 6 decimals, divided by 1e6.

## Raw figures

| Figure | Value |
|---|---|
| Payments (sum over all sellers) | 1,763,608 |
| Dollars (sum over all sellers) | $274,211 |
| Sellers paid | 4,751 |
| Overall Stats panel (cross-check) | 1.7642M txns, $274.0K, 15.1K buyers, 4,861 sellers |
| AX1 (0x7284...2d299c) | 982,192 payments, $18,108, 1,168 buyers |
| X Pay (0x589a...1db3d8) | 154,744 payments, $3,652, 44 buyers |
| Top 10 sellers by dollars | $221,652 |
| Sellers averaging $100+ per payment | 13 sellers, 141 payments, $116,435 |
| Sellers with under $1 for the week | 4,059 |

The panel's seller count (4,861) and the list's (4,751) differ slightly; the list is what we summed. Dollar totals agree within 0.1%.

Largest of the 13 big-ticket sellers: one Solana address, 39 payments, $49,820; one Base address, 1 payment, $20,000. x402scan counts these as x402 transfers; we don't filter them in this edition.

## Arithmetic

- Average payment: $274,211 / 1,763,608 = $0.155 -> "about $0.16"
- Top 10 sellers: $221,652 / $274,211 = 80.8% -> "81%"
- 13 big-ticket sellers: $116,435 / $274,211 = 42.5% (42.46%) -> "42%", on 141 payments (<0.01% of payments)
- AX1 + X Pay: 1,136,936 payments = 64.5% (64.47%) -> "64%"; $21,760 = 7.9% -> "under 8%"
- Everyone else: 626,531 payments (36%), $136,016 (50%)
- Excluding AX1 + X Pay: $252,451 / 626,672 = $0.403 -> "about $0.40"
- Sellers under $1: 4,059 / 4,751 = 85%

Percentages under rule 6 (whole numbers, except under 10%). The first draft of the image showed one decimal (64.5%, 42.5%); replaced with rounded figures before the post went out.

## Post wording

> Agent payments scoreboard, week ending Dec 21
>
> x402scan, past 7 days:
> • 1.76M payments, $274K, about $0.16 each
> • 4,751 sellers got paid, and 4,059 of them took in under $1 for the week
> • Top 10 sellers took 81% of the dollars
> • 13 sellers averaging $100+ per payment took 42% of the dollars on just 141 payments
>
> Counts flip it. AX1 and X Pay took 64% of all payments for under 8% of the money. Leave them out and the average payment is about $0.40.
>
> First week on a fixed 7-day window. Week-over-week starts next Monday.

## Not done yet

- "Adjusted" volume (self-transfers, same-entity loops, test payments removed) needs on-chain data. Not in this edition.
- Median and P90 ticket need payment-level data; x402scan's seller list gives per-seller totals only.
