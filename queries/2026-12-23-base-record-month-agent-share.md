# 2026-12-23 Base: record month for stablecoin payments, agent payments down

Account: @AgentRails_. Post scheduled in X for 2026-12-23 17:07 UTC (12:07 PM ET), with image made by us. Link to be added once it's live.

## Source, read in a browser 2026-12-23 ~15:28 UTC (monthly table) and ~15:36 UTC (daily chart)

https://paymentscan.xyz/chains/base, "Base Payment Flows". Page is labeled BETA.

| | Nov 2026 (30 days) | Dec 2026 to date |
|---|---|---|
| Ramps | $1.006B | $1.148B |
| Cards | $302M | $238.5M |
| Commerce ("Checkouts" in the image) | $15.83M | $9.241M |
| Agentic | $12.38M | $666.8K |
| Total | $1.337B | $1.396B |

- December runs through Dec 22: that is the last day on the page's daily chart. 22 days.
- $1.396B is the highest monthly total in the table (Oct 2023 on). Previous high: November, $1.337B.

## Our math: daily averages

| | Nov, /30 | Dec 1-22, /22 | Change |
|---|---|---|---|
| Ramps | $33.5M | $52.2M | +56% |
| Cards | $10.1M | $10.8M | +8% |
| Commerce | $528K | $420K | -20% |
| Agentic | $413K | $30.3K | -93% |
| Total | $44.6M | $63.5M | +42% |

- One big day: Dec 4 shows $222.8M in ramps, $235.9M total. Without it: (1,396 - 235.9) / 21 = $55.2M a day. The image says so.

## November's agent figure

CoinDesk Research, "State of the Blockchain 2026" (https://www.coindesk.com/research/state-of-the-blockchain-2026): onchain analysis attributes about $11.6M of November's $15.9M in x402 and MPP payments to a single wallet paying itself. That is all chains, not Base only.

An analysis with the same figure, which gives its method: https://dev.to/llm9to5/x402s-159m-november-record-about-116m-is-one-wallet-paying-itself-in-a-circle-58lm (stored copy dated Dec 19). Its limits: the author can't see Paymentscan's facilitator list, and about $1.16M of the $11.6M is estimated from a fixed fee split. The loop was still active on Dec 3.

## Limits

- We did not reproduce the $11.6M onchain. The post attributes it to CoinDesk.
- The post does not say the loop ending caused December's drop. We don't know that it ended.
- Ramps are money moving in and out of crypto, not purchases. They are most of the total in both months.

## Corrected before publishing

The first scheduled version compared December to date with all of November. That breaks README rule 1, and it made cards look down when the daily average is up. Changed to daily averages before the post went out.

## Replies, 2026-12-23

| To | UTC | Source |
|---|---|---|
| @MalikKashif1600 https://x.com/AgentRails_/status/2135757855009718358 | 15:22 | arXiv:2606.26028 v2, abstract: after removing Sybil-flagged feedback, 86.8% of rated agents on Base have no valid feedback. Data through May 13, 2026 |
| @octiohq https://x.com/AgentRails_/status/2135757942423208045 | 15:22 | nginx docs, ngx_http_proxy_module, proxy_buffer_size default 4k or 8k |
| @TamilCrypt0 https://x.com/AgentRails_/status/2135758028951769303 | 15:22 | Paymentscan Base, Dec to date: 1,396 / 0.6668 = 2,094; 9.241 / 0.6668 = 13.9 |
| @SolRishu https://x.com/AgentRails_/status/2135758106592411959 | 15:23 | CoinDesk Research, above |
| @x402fizzl https://x.com/AgentRails_/status/2135758210770629047 | 15:23 | Their own chart, Dec 16-22: $456,947 minus the top address. The other receivers add up to $95.4K. Not checked onchain |
| @Web3MapInk https://x.com/AgentRails_/status/2135758432515018992 | 15:24 | Their x402scan screenshot: $6,962 / 9 payments = $774. Question only |
