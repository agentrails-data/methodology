# 2026-12-11 Black Friday vs the Friday before: EIP-3009 USDC on Base and Polygon

Query: https://dune.com/queries/9290275 (file: dune/black_friday_eip3009_base_polygon.sql). Same method as dune/polygon_eip3009_by_size.sql, extended to Base, with a fixed two-day window.
Run: 2026-12-11 ~21:34 UTC (final labeled version). Unlabeled runs of the same logic at ~21:25 and ~21:29 UTC returned the same counts.
Window: two full UTC days of equal length. 2026-11-20 00:00 to 2026-11-21 00:00 (Friday before) and 2026-11-27 00:00 to 2026-11-28 00:00 (Black Friday).
Scope: native USDC on Base (0x8335...2913) and Polygon (0x3c49...3359), EIP-3009 transfers (AuthorizationUsed event). Size split at $1 on the token amount.

| Chain | Size | Payers included | Fri Nov 20 | Black Friday Nov 27 | Change |
|---|---|---|---|---|---|
| Base | Under $1 | Everyone | 309,611 | 300,694 | -2.9% |
| Base | $1 and up | Everyone else | 6,953 | 8,073 | +16.1% |
| Base | $1 and up | One wallet (0x64e8...2c13) | 22,820 | 306,744 | +1,244% |
| Polygon | Under $1 | Everyone | 230,334 | 235,018 | +2.0% |
| Polygon | $1 and up | Everyone | 83,967 | 74,702 | -11.0% |

Raw figures from the unlabeled run, not used in the post (volume / payers, Nov 20 then Nov 27):
- Base under $1: $4,681 / $4,390; payers 7,776 / 6,539
- Base $1 and up, everyone else: $2,079,883 / $6,647,410; payers 2,360 / 3,917
- Base $1 and up, 0x64e8: $456,571 / $6,136,000; payers 1 / 1
- Polygon under $1: $2,409 / $2,455; payers 363 / 373
- Polygon $1 and up: $5,507,283 / $5,974,497; payers 13,577 / 8,798

Arithmetic:
- Base $1 and up, all payers: 22,820 + 6,953 = 29,773 (Nov 20); 306,744 + 8,073 = 314,817 (Nov 27). 314,817 / 29,773 = 10.6, posted as "10x".
- 300,694 / 309,611 - 1 = -2.9% (posted "down 3%"); 235,018 / 230,334 - 1 = +2.0%; 8,073 / 6,953 - 1 = +16.1%.

One wallet: 0x64e8ffb436a236da487d1c20ff2548a70cf82c13. Breakdown run (scratch SQL, 2026-12-11 ~21:27 UTC, Base, $1 and up, Nov 27):
- 306,744 transfers, 97.4% of Base $1 and up that day, to 2 recipients (0xaf36...2aa9 and 0x524c...78b1), 153,372 each, median amounts $4 and $36.
- First 11:37:00 UTC, last 12:16:08 UTC, so 39 minutes. On Nov 20 it sent 22,820 between 15:21:40 and 16:10:36 UTC.
- We don't know who runs it. The post describes what it did and draws no conclusion about why.

Left out on purpose: Base $1 and up volume for everyone else rose from $2.08M to $6.65M. Not checked for concentration, so not posted.

Stripe reference: Ernie Tedeschi, Nov 28, https://x.com/ernietedeschi/status/2126761033972727947. Link agentic spend +95% on Black Friday vs Friday Nov 20. Same two days as ours. Quoted next to our numbers, not combined with them.

Post wording: "Base under $1: 300,694 vs 309,611, down 3%" / "Polygon under $1: 235,018 vs 230,334, up 2%" / "Base $1 and up looks like a 10x jump, 314,817 vs 29,773. One wallet sent 306,744 of them, all to two addresses, in 39 minutes. Without it, 8,073 vs 6,953, up 16%."

Screenshot: numbers read from the Dune embed of 9290275 (visualization 13349539), laid out with a title and wider rows, watermark "@AgentRails_ · Dune 9290275 · UTC Nov 20 vs Nov 27, 2026". No figures changed. Alt text lists every row.

Process notes:
- Dune version history of 9290275 includes two scratch versions (the breakdown SQL), saved because Dune only offered "Save and run" on the open query. The final saved version is the file in this repo.
- A first attempt at this post went out with the alt text as the body and no alt on the image. Deleted within about two minutes and reposted.

Caveat: EIP-3009 is how x402 settles, but not every EIP-3009 transfer is x402.
Post: https://x.com/AgentRails_/status/2131505165434019847
