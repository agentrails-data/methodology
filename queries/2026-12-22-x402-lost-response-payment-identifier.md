# 2026-12-22 x402 lost responses: who lists payment-identifier

Account: @AgentRails_.
- Post live 18:12 UTC / 1:12 PM ET: https://x.com/AgentRails_/status/2135438309321302028
- Substack (paid) live 18:21 UTC / 1:21 PM ET: https://agentrails.substack.com/p/your-agent-paid-the-answer-never

## Source

Coinbase CDP x402 discovery directory (public), read page by page (limit=1000), started 2026-12-22T18:04:29Z, no failed pages:
https://api.cdp.coinbase.com/platform/v2/x402/discovery/resources

| | Total | List payment-identifier | Share |
|---|---|---|---|
| Listings | 52,334 | 3,890 | 7.4% |
| Domains | 3,800 | 120 | 3.2% |
| Calls, past 30 days | 4,670,283 | 109,459 | 2.3% |

- api.vapinetwork.ai (81,549) + agent402.tools (19,585) = 101,134, 92% of the covered calls. Other 118 domains: 8,325.
- Top 8 domains by calls, none list it: console.ax1.vc 1,833,375; www.api-xpay.com 1,079,064; ax1-new.vercel.app 426,163; x402.clashofcoins.com 215,808; win.oneshotagent.com 140,835; api.mrscraper.com 109,192; agent.pocket.network 105,279; stormstation247.com 100,044.
- Without the top 3 (71% of calls): 109,459 / 1,331,681 = 8.2%.
- 21 of the 3,890 require the ID. 929 listings offer the upfront flow. 0 list transaction-proof.
- offer-receipt: 733 listings, 46 domains, 6,100 calls.

## Specs and docs

x402-foundation/x402 at 5592aac (2026-12-22):
- specs/extensions/payment_identifier.md: same ID, same payload returns the cached response.
- docs/extensions/payment-identifier.mdx: sellers build the response cache themselves; sample keeps responses 1 hour.
- specs/schemes/exact/scheme_exact.md: default flow settles after the handler succeeds; upfront settles first and defines no refund.
- specs/schemes/exact/scheme_exact_transaction_proof.md: lost response recoverable only with payment-identifier (commit 9786422, PR #4807, Dec 22).

MPP:
- tempoxyz/mpp-specs at 7904052 (2026-12-08), draft-httpauth-payment-01.md: servers SHOULD accept an Idempotency-Key and return the original response.
- tempoxyz/mpp at a95aeaf (2026-12-22), SDK proxy page: optional replay; streamed or oversized responses not saved (default limit 1,048,576 bytes).

Limits: covers sellers in Coinbase's directory only. Call counts are Coinbase's. Listing the add-on doesn't prove it works; we made no test payment. Sellers may have their own retry methods.
