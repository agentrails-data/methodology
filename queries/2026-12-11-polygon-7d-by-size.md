# 2026-12-11 Polygon: 7-day EIP-3009 USDC by size

Query: https://dune.com/queries/9287652 (file: dune/polygon_eip3009_by_size_7d.sql; same logic as dune/polygon_eip3009_by_size.sql with a 7-day window, readable bucket labels and ORDER BY)
Check: https://dune.com/queries/9287673 (file: dune/polygon_eip3009_7d_check_rawlogs.sql), rebuilt from raw USDC Transfer and AuthorizationUsed logs, no tokens.transfers
Run: 2026-12-11 ~12:11 UTC. Window: 7 full days, 2026-12-04 00:00 to 2026-12-11 00:00 UTC.
Scope: native USDC on Polygon (0x3c49...3359), EIP-3009 transfers (AuthorizationUsed event).

| Bucket | Payments | Volume | Payers | Exactly 1c | Top 50 payers |
|---|---|---|---|---|---|
| under $1 | 678,399 | $7,791 | 1,844 | 99.62% | 99.64% |
| $1+ | 602,298 | $21,107,553 | 21,767 | 0% | 86.78% |

Check query, same window: under $1 678,395, $1+ 602,296, payers and top 50 shares identical. AuthorizationUsed logs: 1,280,691, equal to the matched transfer count in the check (every authorization matched exactly one transfer). The main query is 6 transfers higher (under 0.001%); the post uses the main query.

Post wording: "Under $1: 678,399 transfers, $7,791, 1,844 payers. 99.6% were exactly 1 cent. Top 50 payers sent 99.6%." / "$1 and up: 602,298 transfers, $21.1M, 21,767 payers. Top 50 payers sent 86.8%."
Token Terminal reference: Polygon 1.6M agentic payments in the past week, from Token Terminal's Dec 10 post. Different definition (x402 + MPP) and window, so it is quoted for context only and not divided against our numbers.

Screenshot: Dune embed of 9287652. Display-only edits before capture: bucket labels shown as "under $1" / "$1 and up", 0 shown as 0%, watermark line added. No figures changed. After posting, the labels moved into the SQL and the table got readable column titles, so later screenshots need no edits besides the watermark; a rerun in the same UTC day returned the same figures.

Caveat: EIP-3009 is how x402 settles, but not every EIP-3009 transfer is x402. We don't know who runs the 50 wallets.
Post: https://x.com/AgentRails_/status/2131362604312613024
