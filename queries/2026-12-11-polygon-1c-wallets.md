# 2026-12-11 Polygon: 50 wallets, 1¢ payments

Query: https://dune.com/queries/9286528 (file: dune/polygon_eip3009_by_size.sql)
Run: 2026-12-11 ~08:40 UTC. Window: 30 full days, 2026-11-11 00:00 to 2026-12-11 00:00 UTC.
Scope: native USDC on Polygon, EIP-3009 transfers (AuthorizationUsed event).

| Bucket | Payments | Volume | Payers | Recipients | Submitters | Exactly 1¢ | Top 10 payers | Top 50 payers |
|---|---|---|---|---|---|---|---|---|
| under $1 | 5,965,773 | $62,838 | 6,025 | 407 | 198 | 99.85% | 27.8% | 99.84% |
| $1+ | 2,116,486 | $113.5M | 90,822 | 23,254 | 1,239 | 0% | 77.9% | 78.9% |

Submitter check (dune/polygon_eip3009_submitters.sql, same window): the top 20 submitters split into
- 5 relayers, ~352K transfers each, ~5.6K payers, 2 recipients, median ~$12.80 (not micropayments)
- 15+ relayers, ~248-250K transfers each, 41-47 payers, 38-46 recipients, median $0.01

Post wording: "50 wallets sent 99.8% of Polygon's sub-$1 gasless USDC payments", "5.97M payments, 99.9% exactly 1¢, $62.8K".
Token Terminal comparison: Polygon 1.6M of 3.9M weekly agentic payments (41%), from Token Terminal's Dec 10 post.

Caveat: EIP-3009 is how x402 settles, but not every EIP-3009 transfer is x402. We don't know who runs the 50 wallets.
Earlier pattern: Four Pillars (Feb 10, 2026) found 30 wallets sending 0.01 USDC on Polygon x402 in Jan 18-31. That recipient (0x66fa...2ec8) was near-idle in Dec 2026.
