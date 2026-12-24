# 2026-12-24 MPPscan 30-day volume vs one OpenRouter top-up

Account: @AgentRails_. Posted directly 2026-12-24 12:20 UTC / 7:20 AM ET, with image: https://x.com/AgentRails_/status/2136074546121941449

## MPPscan

https://www.mppscan.com/ , "All" servers view, read 2026-12-24 12:15-12:20 UTC.

| Window | Payments | Volume | Agents | Servers |
|---|---|---|---|---|
| Past 30 days | 496.2K | $7,107.18 | 3.9K | 234 |
| Past 7 days | 94.9K | $1,111.27 | 3K | 125 |

Top two by dollars, past 30 days: AIsa $2,114.46 (211.4K payments), Mercator $2,068.53 (58.7K payments).

Our math:

- Average payment: 7,107.18 / 496.2K = about $0.014
- Top two share: (2,114.46 + 2,068.53) / 7,107.18 = 58.9%, shown as 59%

Past 7 days, used in a reply: AIsa 49.6K payments, OpenRouter 285 payments and $7.90.

These are rolling windows. The numbers move every day.

## OpenRouter

https://openrouter.ai/docs/guides/features/agent-credit-purchases , read 2026-12-24 12:19 UTC. Minimum purchase $5 in credits. Tempo payments are capped at $10,000 including fees.

The $10,000 is a cap, not a payment we saw.

## Enterprise Onchain

State of Agents 2026, data as of 2026-12-01: https://www.enterpriseonchain.com/state-of-agents

- $8,100 of MPP payments on Tempo looked like real buying in November 2026
- January to November 2026, x402 on Base and Solana plus MPP on Tempo: $19.1M paid, $5.0M (26%) looked like real buying, $11.6M (61%) circular
- Their rule: payments from buyers the seller didn't fund, to a seller with at least three such buyers that month. They call it an estimate. We did not rerun their queries.

## What we can't see

- MPPscan doesn't publish a methodology page. It describes itself as tracking MPP on Tempo. We read that as leaving out MPP payments made by card.
- We haven't confirmed whether OpenRouter's new credit purchases show up under its MPPscan listing.
- November (Enterprise Onchain) and the past 30 days (MPPscan) are different windows, and MPPscan's total is unfiltered.

## Replies (7)

| To | Reply | Source |
|---|---|---|
| @cuysheffield | https://x.com/AgentRails_/status/2136075299054035322 | MPPscan, past 7 days |
| @0xgilllee | https://x.com/AgentRails_/status/2136075448094466222 | Enterprise Onchain |
| @stripe | https://x.com/AgentRails_/status/2136075844259090740 | OpenRouter docs, MPPscan |
| @termix_ai | https://x.com/AgentRails_/status/2136076015286063582 | Enterprise Onchain |
| @awxjack | https://x.com/AgentRails_/status/2136076061519880593 | EBA fall survey, 85 banks, from our Dec 22 post |
| @KasGateHQ | https://x.com/AgentRails_/status/2136076127626232242 | queries/2026-12-23-x402-price-check-reverted.md |
| @runmothai | https://x.com/AgentRails_/status/2136076177261699078 | OpenRouter docs |

New follows: @0xgilllee, @curiosahil, @awxjack, @axelar, @MPP32_dev, @wislacode, @Austinxlab, @eliascrp2, @AverinKai, @Nxtlvl, @LordOfAlts, @resumenejecutiv.
## Second post and Substack: all-time view

Post, 2026-12-24 12:42 UTC / 7:42 AM ET, with image: https://x.com/AgentRails_/status/2136080053062828468

Substack, 12:41 UTC / 7:41 AM ET, paid, paywall after a two-paragraph opening: https://agentrails.substack.com/p/mpp-did-7107-in-30-days-one-openrouter

MPPscan, "All" servers, all time, read 2026-12-24 12:39 UTC:

| | Payments | Dollars | Agents |
|---|---|---|---|
| Everything | 5.4M | $456.3K | 225.8K |
| Largest listing by dollars | 1.4M | $352.2K | 208.5K |
| OpenRouter | 59.5K | $300.19 | 962 |

Our math: 352.2 / 456.3 = 77%. Everyone else is about $104K and about 4.0M payments. $10,000 / $300.19 = about 33x. The largest listing showed as last active 25 days ago.

Enterprise Onchain describes one seller behind most of MPP's circular money but doesn't name it. We haven't matched it to any MPPscan listing, so the post and the Substack leave the listing's name out.

Also used in the Substack: Lumière PayCheck, about 581,000 SDK-tagged MPP payments and about $10,400, Oct 28 to Nov 27 (https://dev.to/book0feli/we-started-grading-mpp-endpoints-heres-what-1226-of-them-look-like-222). It sells endpoint checks to MPP sellers. Not independently checked.
