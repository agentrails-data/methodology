# Dune queries

Built from raw onchain logs plus Dune's `tokens.transfers`, so every step is visible.
(Dune's curated `payments.agentic_payments` table needs an Enterprise dataset; we don't use it.)

| File | What it answers |
|---|---|
| polygon_eip3009_by_size.sql | Polygon EIP-3009 USDC transfers under $1 vs $1+: payments, volume, payers, share at exactly 1¢, top 10 / top 50 payer share. Dune 9286528 |
| polygon_eip3009_submitters.sql | Top 20 tx submitters (facilitators / relayers) for those transfers |
| black_friday_eip3009_base_polygon.sql | Base and Polygon EIP-3009 USDC transfers, Fri Nov 20 vs Black Friday Nov 27 (UTC), under $1 vs $1 and up, with one large Base payer split out. Fixed two-day window. Dune 9290275 |

Definitions:
- EIP-3009 transfers are found by the `AuthorizationUsed` event on native USDC, then joined to the USDC transfer from the same authorizer in the same tx.
- EIP-3009 is how x402 settles. Not every EIP-3009 transfer is x402. Posts say so.
- UTC, last 30 full days. Results change daily; each pull note records the run time.
