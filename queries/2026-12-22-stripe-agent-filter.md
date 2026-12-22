# 2026-12-22 Stripe's agent payment filter, what it can miss

Account: @AgentRails_. Post (posted directly, with image): https://x.com/AgentRails_/status/2135228298599010571, 2026-12-22 04:17 UTC (Dec 21, 11:17 PM ET). Image made by us: queries/img/2026-12-22-stripe-agent-filter.jpg

## Sources, read 2026-12-22 ~03:55 UTC

Read through a page fetcher that serves stored copies. Copy times in UTC.

- Stripe docs, Agentic payment detection (copy 2026-12-21 07:10, from before Stripe's Dec 21 post): https://docs.stripe.com/agentic-commerce/concepts/agent-identification
- Stripe docs, Supported attributes for Radar rules (copy 2026-12-21 17:38): https://docs.stripe.com/radar/rules/supported-attributes
- Stripe docs, Radar rules reference, Missing attributes (copy 2026-12-19 21:12): https://docs.stripe.com/radar/rules/reference
- Filter launch: @stripe post, Dec 21, seen as quoted by other accounts; behavior described by StartupHub.ai (Dec 21): https://www.startuphub.ai/ai-news/artificial-intelligence/2026/stripe-agentic-transactions-filter-agent-ready
- Lead: @vsachar's X article, Dec 21 (status 2135172286558896281). The "empty list doesn't mean none" point is his; we checked it against the docs above.

## Claims

| As posted | Source |
|---|---|
| Dashboard filter for payments made by AI agents, just added | @stripe post, StartupHub.ai |
| Three signals: payment credential, browser signals, identity the agent presents | Agentic payment detection |
| Browser signals only where Stripe.js or Radar.js is running | Same page |
| Stripe only sometimes receives the identity | Same page: the party that receives the request can check it, and sometimes that's Stripe |
| Empty list doesn't mean no agent bought; a regular card on a checkout without either script can go through unlabeled | Our reading of the three signals. Stripe doesn't say this |
| Radar's agent flag is listed under cards | Supported attributes, `is_agent_initiated` |
| True/false attributes read as false when a payment doesn't have them | Rules reference. Stripe's example is `is_new_card_on_customer` on ACH and SEPA, not the agent flag |

Limits: the pages we read give no accuracy rate or count of missed agent payments. We haven't tested the filter on a live account.

Left out: StartupHub.ai's 302-store test (vendor research) and Adyen's under 0.5% agentic share (read in secondary reports).
