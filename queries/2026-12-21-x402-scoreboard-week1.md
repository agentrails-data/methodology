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

## Substack, Dec 21, 08:17 UTC (3:17 AM ET)

"More than half of x402's money last week went to addresses with no x402 service." Paid, paywall after a two-paragraph opening, free preview to free subscribers. https://agentrails.substack.com/p/more-than-half-of-x402s-money-last

Same 7-day pull (re-read 08:10 UTC, totals unchanged: 4,751 sellers, 1,763,608 payments, $274,211).

### Top 10 sellers by dollars

| # | Seller | Chain | Facilitator | Payments | Dollars | Buyers | Identification |
|---|---|---|---|---|---|---|---|
| 1 | 3MZVk9...9kNfYX | Solana | Coinbase | 39 | $49,820 | 11 | x402scan resources: laso.finance (prepaid cards, push-to-card, gift cards, ACH, Venmo/PayPal payouts; priced up to $10,000), plus Moonbeam and Taifoon routes for laso-finance. All-time on x402scan: ~$1.08M, 613 requests, 118 buyers |
| 2 | 0xc7c6...c4ff | Base | Coinbase | 543 | $43,895 | 188 | No x402scan resource. Basescan: EOA, no tag, funded by an address labeled "Gate 1" |
| 3 | 7xvu...VDVP | Solana | Coinbase | 351 | $27,009 | 28 | No x402scan resource. Solscan page did not load |
| 4 | 0xfa02...ac82 | Base | FluxA | 1 | $20,000 | 1 | No x402scan resource. Basescan tags "Binance", "Binance Deposit Address" (stored copy dated Nov 28) |
| 5 | 0x5996...f39e | Base | Coinbase | 30 | $19,246 | 3 | No x402scan resource. Basescan tag "REPPO: Deployer", ENS reppodao.eth |
| 6 | 0x7284...2d299c | Base | Coinbase | 982,192 | $18,108 | 1,168 | AX1 (ax1.vc, console.ax1.vc) |
| 7 | 5Axx...cNjG | Solana | Coinbase | 749 | $17,649 | 3 | No x402scan resource. Solscan: no label |
| 8 | 0xffde...6003 | Base | Coinbase | 9 | $9,519 | 2 | No x402scan resource. Basescan: EOA, no tag |
| 9 | 0x47d3...9dda | Base | Coinbase | 3,825 | $8,271 | 26 | x402.dtelecom.org |
| 10 | 0xbe87...1db2 | Base | FluxA | 34 | $8,134 | 5 | No x402scan resource. Basescan: EOA, no tag |

Also among the 13 sellers averaging $100+: 0xcc74...8ae3, web3map.ink "Web3Map Max" subscription (priced $199.90 to $1,702.48), 12 payments, $5,708, 12 buyers.

"No x402 resource" = x402scan's resources page for the address lists no origin. It does not mean the seller isn't a real business.

### Arithmetic

- Listed (Laso, AX1, dTelecom): $76,199 / $274,211 = 27.8% -> "28%"
- Unlisted seven: $145,452 / $274,211 = 53.0% -> "53%"
- Averages: all $0.155; ex AX1+X Pay $252,451 / 626,672 = $0.403; ex 13 big-ticket $157,776 / 1,763,467 = $0.089; ex both $136,016 / 626,531 = $0.217
- Chains (seller chain sets): Base 4,411 sellers, 1,652,904 payments (93.7%), $177,109 (64.6%), $0.107 avg; Solana 340 sellers, 110,704 payments (6.3%), $97,102 (35.4%), $0.877 avg
- Solana top 3 (Laso, 7xvu, 5Axx): $94,478 / $97,102 = 97.3%
- Facilitator sets: Coinbase only $219,901 (80.2%), 1,591,120 payments (90.2%); FluxA only $32,952 (12.0%), 17,434 payments; mrdn $11,414; PayAI only $6,203, 104,492 payments; multi-facilitator sellers ~$1.2K (<1%)
