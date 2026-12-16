# AgentRails Methodology

How AgentRails counts. Same content as the pinned X Article, plus the pull notes behind each data post and a full change log.

Last updated: 2026-12-16

## Sources

### x402scan
- Used for: x402 payment counts, dollar volume, buyers and sellers, split by facilitator and server.
- Counts raw onchain settlements. No wash filter. Agent, script, self-test and farmed payments all count the same.
- Chains: Base and Solana (checked 2026-12-11).
- Rolling windows (24h, 7d, 30d). We record the pull date.

### Agentic.Market
- Used for: per-service prices and volume.
- Run by Coinbase. Services are indexed when the CDP facilitator processes a payment with discovery enabled, so it mostly reflects CDP traffic.
- No published test or wash filter found.

### Keyrock (with Coinbase, Tempo, Virtuals)
- 176M x402 payments, ~$73M settled, May 2025 to Apr 2026. Median payment $0.01 to $0.10. 76% under $0.30. 98.6% USDC.
- Co-published with parties that build on or use these rails. Filtering method not described.

### Bitquery
- 18.3M payments, $2.59B, Aug 2026.
- Counts every gasless USDC authorization (EIP-3009) on five EVM chains, agent-related or not.

### Token Terminal
- Used for: agentic payment counts, volume and senders by chain (tokenterminal.com/explorer/agentic-payments).
- Counts stablecoin payments through x402 and MPP, across more chains than x402scan (Base, Polygon, Arc, Solana, Celo, Algorand, BNB Chain, Tempo and others as of 2026-12-11).
- Wash filtering not described on the page.

### TRM Labs
- Used for: how much screened x402 volume looks like agents.
- "Who's Actually Paying?", Sept 9, 2026. ~$52.7M across 198.9M x402 payments since May 2025. After removing self-payments, bulk flows from one or two payers and sellers with under 10 buyers: $25.62M. 0.6% to 7.5% of that looks like agents, depending on which of TRM's two tests you use.
- TRM says its tests may undercount single-purpose agents.

### Paymentscan
- Used for: crypto commerce volume by chain and provider.
- Page is in beta. Monthly totals as displayed; we note when the chart and its bars disagree.

### Our own Dune queries
- Used for: EIP-3009 USDC transfers on Base and Polygon, by size, payer concentration and submitter.
- Built from raw logs plus `tokens.transfers`. SQL and Dune IDs in `queries/dune/`.
- EIP-3009 is how x402 settles. Not every EIP-3009 transfer is x402.

### Protocol repos on GitHub
- Used for: whether a protocol is still being worked on in public. Commits on the default branch, open PRs and issues, CLA signatories.
- Shows code activity, not usage.

### Company and vendor figures
- Forter, Accertify, Triple Whale, Sardine, Akamai, Stripe (Link data via Ernie Tedeschi), Coinbase.
- Each uses its own merchants, window and comparison group. We quote them side by side and don't average them.

### Stablecoin supply
- DefiLlama (supply by chain and peg). Blockworks figures only as reported by others when the original is paywalled, and we say so.

## Rules
1. Equal windows, or daily averages, and the post says which.
2. Payments and dollars reported separately.
3. Every data post has a pull note with source, exact page or query, pull time and date range. The post gives the date range or check date. The source name can sit in the chart, a reply or the pull note (since 2026-12-12).
4. USD. Under $1: dollar decimals, never ¢ or "cents" ($0.25). Rounded to the cent, except sub-cent amounts, which keep their real decimal places ($0.003, $0.0001). $1 and up: K / M / B.
5. Time in UTC. Rolling dashboard windows labeled with pull date.
6. Three significant figures for counts and dollars of $1 and up (under $1: see rule 4). Whole-number percentages, except under 10%. "~" = rounded or estimated. Ratios from unrounded inputs when available.
7. No usage data: "announced", "pilot", "volume not disclosed".
8. Authorized, settled onchain, received by merchant are different events.
9. No causal claims the data doesn't show.
10. Repo checks use commits on the default branch, dated in UTC, with the commit hash in the pull note. Re-checked on the day of posting.
11. Each post gets a pull note and a change log line within 24 hours.

## Known limits
- Raw counts overstate agent activity. When one source dominates a period, we show the figure with and without it.
- Keyrock vs Bitquery: ~$0.41 vs ~$141 average payment. 88% of Bitquery's Aug $2.59B is Circle's CCTP bridge extension on Arbitrum. Without it: $317M. Remaining gap to Keyrock's ~$73M (11 months) unexplained.
- Chain coverage differs by source.
- Onchain data shows wallets, not agents.
- GitHub shows code, not usage. A CLA signature means a company may contribute code, not that it has integrated.
- Dune queries can be edited after a post. The SQL in `queries/dune/` is the version behind the numbers.

## Disclosures
No sponsors. No token or equity positions in anything we cover.

## Layout
- `README.md` this file
- `CHANGELOG.md` every methodology change and correction, one line each
- `queries/` one pull note per data post: source, pull time, raw figures and arithmetic
- `queries/dune/` the SQL behind our own onchain numbers, with Dune query IDs
