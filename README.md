# AgentRails Methodology

How AgentRails counts. Same content as the pinned X Article, plus the pull notes behind each data post and a full change log.

Last updated: 2026-12-11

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

## Rules
1. Equal windows, or daily averages, and the post says which.
2. Payments and dollars reported separately.
3. Source and date range on every data post.
4. USD. Under $1 in cents (2.6¢). Above that K / M / B.
5. Time in UTC. Rolling dashboard windows labeled with pull date.
6. Three significant figures for counts and dollars. Whole-number percentages, except under 10%. "~" = rounded or estimated. Ratios from unrounded inputs when available.
7. No usage data: "announced", "pilot", "volume not disclosed".
8. Authorized, settled onchain, received by merchant are different events.
9. No causal claims the data doesn't show.

## Known limits
- Raw counts overstate agent activity. When one source dominates a period, we show the figure with and without it.
- Keyrock vs Bitquery: ~$0.41 vs ~$141 average payment. 88% of Bitquery's Aug $2.59B is Circle's CCTP bridge extension on Arbitrum. Without it: $317M. Remaining gap to Keyrock's ~$73M (11 months) unexplained.
- Chain coverage differs by source.
- Onchain data shows wallets, not agents.

## Disclosures
No sponsors. No token or equity positions in anything we cover.

## Layout
- `README.md` this file
- `CHANGELOG.md` every methodology change and correction, one line each
- `queries/` source, pull time, raw figures and arithmetic behind each data post
