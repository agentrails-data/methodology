# 2026-12-24 Visa's shopping benchmark, and who pays when an agent gets it wrong

Account: @AgentRails_. Scheduled in X for 2026-12-24 20:20 UTC (3:20 PM ET), with image made by us (queries/img/2026-12-24-visa-benchmark-who-pays.png). Link to be added once it's live.

| Figure / fact | Source | Notes |
|---|---|---|
| 22 models, 12 labs, 15 scenarios, three attempts each | Visa press release, Nov 5, 2026 (usa.visa.com, releaseId 22936), stored copy | Checkout, payment and order placement not tested yet |
| 57.2% of runs passed, 42.8% failed | Same | |
| 54% of failed runs still ended in a purchase | Same | Product missed the customer's requirements, or not all requirements were uncovered first |
| About 23% of all runs failed and bought anyway | Our math: 0.428 x 0.54 = 23.1% | Remaining 19.7% failed without a purchase, shown as 20% |
| Cardholder responsible for the agent provider's actions | Visa Core Rules, Oct 24, 2026 edition, 4.1.23.10 | Read Dec 17, see queries/2026-12-17-agent-dispute-rules.md |
| Amex to protect eligible card members from agent error "in the future"; registered agent list "coming soon" | americanexpress.com/en-us/company/agentic-commerce/ | Read in a browser Dec 24, ~18:45 UTC. US cards; agent must be registered; return attempted first where possible |

- A failed run doesn't always mean the wrong item. Some bought before uncovering every requirement.
- Test runs, not live orders.
