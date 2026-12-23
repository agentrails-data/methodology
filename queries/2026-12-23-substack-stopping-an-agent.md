# 2026-12-23 Substack: You can stop an AI agent's next payment. The last one is harder.

https://agentrails.substack.com/p/you-can-stop-an-ai-agents-next-payment . Published 10:34 UTC (5:34 AM ET), paid, paywall after a two-paragraph opening, three images made by us.

x402 cap and price check: queries/2026-12-23-x402-price-check.md. Stripe agentic tokens: queries/2026-12-23-stripe-agentic-token-revoke.md. New here, x402 repo at dcd6d4f6:

| Claim | Where |
|---|---|
| Client sets expiry to now plus the seller's `maxTimeoutSeconds` | typescript/packages/mechanisms/evm/src/exact/client/eip3009.ts |
| Seller default is 300 seconds when none is set | typescript/packages/core/src/server/x402ResourceServer.ts |
| No `cancelAuthorization` call | Text search of typescript/packages/mechanisms/evm/src. The upto spec mentions it as a token-supported path |
| `cancelAuthorization` is optional in the standard | EIP-3009 |

The $50 token / $20 purchase case is our worked example from Stripe's documented behavior. We didn't test a live card after a revoke.
