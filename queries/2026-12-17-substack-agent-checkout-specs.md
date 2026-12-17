# 2026-12-17 Substack: The Agent Checkout Specs Have Gone Quiet

Type: announced vs live. Repo data plus one vendor figure, no usage data from the protocols.

Published: https://agentrails.substack.com/p/the-agent-checkout-specs-have-gone
Published Dec 16, 2026 8:01 PM ET (Dec 17 01:01 UTC), sent by email to subscribers.

## Sources
- ACP: https://github.com/agentic-commerce-protocol/agentic-commerce-protocol (see queries/2026-12-16-acp-cla-signatories.md)
- AP2: https://github.com/google-agentic-commerce/AP2 (see queries/2026-12-16-ap2-fido-repo.md)
- Visa TAP: https://github.com/visa/trusted-agent-protocol (see queries/2026-12-16-visa-tap-repo.md)
- FIDO Alliance, Apr 28, 2026: https://fidoalliance.org/fido-alliance-to-develop-standards-for-trusted-ai-agent-interactions/
- Forter Agentic BFCM, updated Dec 14, 2026: https://ai.forter.com/agentic-bfcm (see queries/2026-12-16-replies-x402scan-forter.md)
- Repo checks: default branch, 2026-12-16 UTC (rule 10).

## Figures used
- Forter: store pages 65% of flagged agent orders in the week of Sep 21, 85% in the week of Dec 7. Muse detection began Sep 21. Google is the only agent tagged protocol-only.
- ACP: 102 commits on main, last 2026-07-18 04:51 UTC (7fdd78d, #281). 10 corporate CLA signatories.
- AP2: v0.2.0 tagged 2026-04-28; last commit on main 2026-04-29 16:51 UTC (e1ea56d, #246); 54 commits. Spec work in FIDO's Payments Technical Working Group, chaired by Mastercard and Visa members, membership required.
- Visa TAP: 6 commits, last 2025-10-28 22:43 UTC (16d59bd); 12 open PRs, 14 open issues; README calls it a complete sample implementation.

## Overlap check
- Checked against the 4 earlier issues before publishing. The Dec 12 issue already covered Forter's agent mix, checkout-method tags and order values, so this issue links to it and only adds the 65% to 85% store-page split. The repo checks are new.

## Not done
- No usage data from ACP, AP2 or TAP. TAP's 12 open PRs not reviewed. UCP repo not checked.
