# 2026-12-14 / 2026-12-15 TRM Labs: how much x402 volume looks like agents

Type: third-party report. No own data. Backfilled 2026-12-16.

## Source
TRM Labs, "Who's Actually Paying? Measuring AI Agent Payments Onchain", Noah Hodge, Sept 9, 2026 (page metadata: modified Nov 26, 2026).
https://www.trmlabs.com/trm-tech-blog/whos-actually-paying-measuring-ai-agent-payments-onchain
Re-read 2026-12-16 ~23:10 UTC.

## Figures (as reported)
- USD 52.7M across 198.9M settlement transactions mediated by known x402 facilitators since May 2025, on Base, Solana and Polygon. Facilitators not named.
- Filters: addresses paying themselves, bulk flows from one or two payers, sellers with fewer than ten distinct buyers. "About half of settled volume falls away."
- Left after filters: USD 25.62M of screened x402 commerce
- Agent share: 0.6% (strict test) to 7.5% (permissive test) of USD 25.62M
  - Permissive: payer could plausibly be an agent (facilitator-broadcast, average under $1, prices vary)
  - Strict: also sustained activity across months, plus registration in a public agent registry (ERC-8004) or payments to more than one seller
- Agent volume: roughly USD 5,000 to 11,000 a month
- USDC: USD 52.47M of USD 52.68M (99.6%)
- TRM's caveat: many agents could be single-purpose, paying one service repeatedly, which its test reads as a script, so it may understate the space

## Arithmetic (ours)
- 25.62M x 0.6% = $0.154M; 25.62M x 7.5% = $1.92M
- 52.7M / 198.9M = $0.26495 average per payment, posted as "about $0.26". Inputs are TRM's rounded figures.
- 25.62 / 52.7 = 48.6%

## Notes
- Two posts on the same report a day apart (Dec 14, Dec 15). The Dec 15 post adds the dollar range, the average and the monthly figure.
- TRM's window (May 2025 onward) differs from Keyrock (May 2025 to Apr 2026) and x402scan (rolling). Not combined.

Post wording (Dec 14): "TRM Labs counted about $52.7M across 198.9M x402 settlement transactions since May 2025." / "It removed self-payments, bulk flows from one or two payers, and sellers with under 10 buyers. $25.62M was left." / "Of that, 0.6% to 7.5% looks like agents." / "TRM says a script and an agent leave the same onchain record, so it gave a range." / "99.6% settled in USDC."
Post: https://x.com/AgentRails_/status/2132410120986656864

Post wording (Dec 15): "TRM Labs puts the agent share of screened x402 volume at 0.6% to 7.5%." / "That's about $154K to $1.92M out of $25.62M. (25.62M x 0.6%, 25.62M x 7.5%)" / "TRM started with $52.7M across 198.9M x402 payments since May 2025. Average payment was about $0.26. (52.7M / 198.9M)" / "They filtered out self-payments and bulk flows, and dropped sellers with under 10 buyers. That left $25.62M." / "Separately, TRM puts what agents move at roughly $5K to $11K a month. 99.6% of everything settled in USDC." / "TRM also says an agent that pays one service over and over reads as a script, so the range could run low. Data is from their Sept 9 report."
Post: https://x.com/AgentRails_/status/2132791043942965518
