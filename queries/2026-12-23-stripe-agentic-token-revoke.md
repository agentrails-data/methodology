# 2026-12-23 Stripe agentic tokens: what a revoke doesn't cancel

Account: @AgentRails_. Post scheduled in X for 2026-12-23 13:47 UTC (8:47 AM ET), with image made by us. Link to be added once it's live.

## Sources, read in a browser 2026-12-23 ~05:40 UTC

- https://docs.stripe.com/agentic-commerce/concepts/agentic-tokens (marked private preview)
- https://docs.stripe.com/payments/vault
- https://stripe.com/blog/introducing-stripe-vault (dated 2026-12-18)

| Claim | Where |
|---|---|
| A revoke stops future credential resolution. It doesn't cancel credentials already returned or revoke the card's underlying agentic token | Agentic tokens, "Revoke an SPT" |
| Leaving out `amount_reserved` reserves the full remaining amount | Agentic tokens, "Retrieve the agentic token and cryptogram" |
| Tokens are bound to the agent platform, not a specific merchant | Agentic tokens, intro |
| Each cryptogram is single-use, for a specific amount | Agentic tokens, "How agentic tokens work" |
| Visa and Mastercard | Docs and blog; the blog says more networks are coming |

Wording: the post's "payment codes" are the returned credentials, the token number plus a single-use cryptogram. "Token" in the first line is the shared payment token (SPT) the platform revokes, not the network's agentic token, which the image lists on its own row. We didn't test whether a pulled code still authorizes after a revoke; the docs only say not to treat a revoke as confirmation that it won't.

## Replies, 2026-12-23

| To | UTC | Source |
|---|---|---|
| @patnir https://x.com/AgentRails_/status/2135683874768527505 | 10:28 | Directory: queries/2026-12-22-x402-lost-response-payment-identifier.md. Sellers: x402scan 7 days ending Dec 21, queries/2026-12-21-x402-scoreboard-week1.md. Different scopes; x402scan's sellers aren't all in the directory |
| @syra_agent https://x.com/AgentRails_/status/2135683968053985552 | 10:28 | arXiv:2607.12575, 84.98% of settlements fictitious or internal. queries/2026-12-21-arxiv-x402-authenticity.md |
| @Mb_you_know https://x.com/AgentRails_/status/2135684026983907463 | 10:28 | x402 docs/sdk-features.md at dcd6d4f6 |
| @jeff_weinstein https://x.com/AgentRails_/status/2135684442329170305 | 10:30 | This note |
