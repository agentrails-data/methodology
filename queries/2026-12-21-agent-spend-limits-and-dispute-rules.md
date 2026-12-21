# Agent spend limits, the checkout funnel, and who answers for an agent purchase

Posts: AgentRails, Dec 20-21, 2026. Times UTC with ET in brackets. Same Visa/bank terms as `queries/2026-12-20-bank-terms-vs-regulators.md`.

## 1. Who answers for a disputed agent purchase

Posted directly Dec 21, 00:05 UTC (Dec 20, 7:05 PM ET), with image.

Claim: when an agent's purchase gets disputed, the answer runs through three sets of rules (Visa's card rules, Shopify's merchant record, the bank's account terms), and none of them sets a separate dispute process.

| Figure / fact | Source | Definition / window |
|---|---|---|
| Agent acts only on cardholder-defined criteria | Visa Core Rules, Oct 2026 edition, 4.1.23.4 | Agent transactions section |
| Order confirmation kept at least 120 days | Visa Core Rules 4.1.23.8 | Same |
| Repeat transactions need cardholder consent and acknowledgement | Visa Core Rules 4.1.23.9 | Same |
| Cardholder responsible for the agent's actions within those criteria | Visa Core Rules 4.1.23.10 | Same |
| No separate dispute process in 4.1.23; disputes use the standard reason codes | Visa Core Rules 4.1.23 read in full | Absence noted on Dec 20 read |
| Payment authorization record for agent orders | Shopify, Nov 25, 2026 | Merchant-side record |
| Wells Fargo (Nov 24) and PNC (Dec 19) agent terms | See bank-terms pull note | Effective dates |

## 2. Banks aren't the bottleneck

Scheduled in X, Dec 21, 01:43 UTC (Dec 20, 8:43 PM ET), with image.

| Figure / fact | Source | Definition / window |
|---|---|---|
| Bank authorization rate, agent-led orders 93.9% vs human-led 92.8% | Signifyd, "7 agentic commerce trends to watch in 2027" | Sept-Nov 2026, Signifyd network |
| 10,251 agent sessions with a detected purchase across 979 stores, about 1 in 500 sessions | Microsoft Clarity, Dec 3, 2026 post | Nov 18-30, 2026; Clarity notes some may include a human finishing the purchase |

Notes:
- The two windows and populations differ. The post and image show them side by side, not as a funnel.
- Not used: Clarity's Aug 13-Sep 9 study, "Checkout" event in 25.21% of agent sessions vs 14.65% for humans. The event is not a completed order (humans show "Order success" at 1.79%), so it can't support "agents reach checkout and stall." See correction below.

## 3. Spend limits: per purchase vs running total

Scheduled in X, Dec 21, 03:19 UTC (Dec 20, 10:19 PM ET), with image.

| Figure / fact | Source | Definition / window |
|---|---|---|
| Delegated payment allowance: reason one_time, max_amount, currency, expires_at, bound to one merchant_id and one checkout_session_id | Agentic Commerce Protocol delegated payment spec (OpenAI; Adyen docs) | Read Dec 20 |
| payment.budget (max, currency), used with payment.agent_recurrence; passes if requested amount plus the sum of previously closed mandates is at or under max | AP2 v0.2, Payment Mandate page (ap2-protocol.org/ap2/payment_mandate/) | Read Dec 20 |
| agent_recurrence: frequency ON_DEMAND to ANNUALLY, optional max_occurrences; amount_range: max, optional min | Same | Same |
| Page names the creator (shopping agent), renderer (trusted surface) and verifiers (credential provider, network, merchant payment processor); no party named to keep the budget tally | Same | Absence noted on Dec 20 read |
| Agent acts on cardholder-defined criteria; repeat transactions need consent and acknowledgement | Visa Core Rules 4.1.23.4, 4.1.23.9 | Oct 2026 edition |

Notes:
- "$10 per purchase, $1,000 across 100 orders" is our illustration, not a sourced case.
- AP2 schema says amounts are integer minor units, but the page's own example uses 100.50.
- A Teneo promo post used a similar $10 / $1,000 example. Not cited.

## 4. Substack, Dec 21, 00:27 UTC (Dec 20, 7:27 PM ET)

"Who's counting an AI agent's total spend?" Paid, paywall after a two-paragraph opening. Sections 3 above plus:

| Figure / fact | Source | Definition / window |
|---|---|---|
| Shared payment token issued to the seller's Stripe profile for each transaction; usage_limits currency, max_amount, expires_at; deactivated when consumed, expired or revoked | Stripe docs, "Shared payment tokens" (agent view), API version 2026-09-30.preview | Read Dec 20 |
| "authorization rules and spending limits that are programmatically enforced" | Mastercard press release, Agent Pay for Machines, Jun 10, 2026 | Machine payments product, not consumer cards; per-token vs account-level not stated |

## 5. Replies, Dec 20 evening ET

Numbers taken from the existing number bank; original sources in the pull notes where each was first used.

| Account | Data point |
|---|---|
| useautonomo | x402 November: 13.42M transactions, $1.63M, about $0.121 each (AgentEconomy) |
| emmacui | PNC Dec 19 agent terms vs Wells Fargo |
| defitea_ | 88% of the $2.59B August EIP-3009 volume (Bitquery) was one Arbitrum bridging contract |
| marketingmilica | Signifyd 93.9% authorization for agent-led orders |
| Defipeniel | Base and Polygon: 98% of payments, under 7% of dollars |

Authors followed where not already followed.

## 6. Corrections

- Deleted duplicate reply under juokaz (status 2124171797713363317): removed 2124330773927108816, kept 2124196696020427005.
- Deleted reply to privilegemendes (status 2134715664183312524) that read Clarity's 25.21% "Checkout" event as agents reaching checkout and stalling. The event isn't a completed order. Not reposted.
