# 2026-12-21 x402 on Base, what a 280-day census can prove

Account: @AgentRails_. Post (posted directly, with image): https://x.com/AgentRails_/status/2134976654170796457, 2026-12-21 11:37 UTC (6:37 AM ET). Replaces 2134970907131363333 (11:15 UTC, deleted, see Correction).

## Source

- Paper: Shengchen Ling, Yajin Zhou, Lei Wu, Cong Wang, "How Agentic Is Agentic Commerce? A Population-Scale Measurement of x402 Adoption and Authenticity," arXiv:2607.12575, submitted 2026-07-14.
- Abstract: https://arxiv.org/abs/2607.12575 . PDF: https://arxiv.org/pdf/2607.12575 . Both read 2026-12-21 ~11:05 UTC.
- Lead came from @Gabyyweb3 (Dec 21), who quoted 136.7M settlements, $44.12M and 84.98% "fictitious or internal". Checked against the paper before use.

## Window and data

- Base, 2025-09-17 to 2026-06-23 (280 days).
- A settlement = a USDC transfer that emits the EIP-3009 `AuthorizationUsed` event, relayed by one of 30 listed facilitators. Facilitator list from Allium and x402scan. True payer resolved through the meta-transaction layer.
- Catalog for "nameable service": Coinbase's CDP Bazaar.

## Figures used

| Figure | Paper value | As posted |
|---|---|---|
| Settlements | 136,708,672 | ~137M (see correction below) |
| Value | $44,121,383.81 | $44.1M |
| C1 fictitious, share of settlements | 21.20% | 21% |
| C2 internal (linked cluster), share of settlements | 63.78% | 64% |
| C1 share of value | 54.08% | 54% |
| Ceiling, everything not proven fictitious (C2 + C3 value) | $20,258,746.09 (45.92%) | $20.3M |
| Floor, C3 value reaching a CDP Bazaar service | $187,861.35 | ~$188K, 0.43% (see correction below) |

Definitions, paraphrased from the paper:
- C1 fictitious: payer and payee are the same wallet, or the settlement sits in a provably closed cluster where every transfer recirculates inside and none crosses the boundary. The only tier the paper calls manufactured.
- C2 internal: payer and payee resolve to one cluster linked by a shared bespoke seed funder or an improbable shared vanity-address pattern; cluster not fully closed. The paper does not claim one controlling entity.
- C3 unattributed: everything else. $12,835,401.84 in total, of which $187,861.35 reaches a CDP Bazaar service.

## Our math (image)

Value split, sums to $44,121,383.81:
- C1: $44,121,383.81 - $20,258,746.09 = $23,862,637.72 (54.08%)
- C2: $7,423,344.25 (16.82%)
- C3 outside the catalog: $12,835,401.84 - $187,861.35 = $12,647,540.49 (28.67%)
- C3 to a CDP Bazaar service: $187,861.35 (0.43%)

## Wording choices

- $187,861 is presented as the paper's floor, $20.3M as its ceiling. The post does not say the rest is fake; recipients outside the catalog may be real services.
- 21% / 64% are shares of settlements; 54% is share of value. The post labels the value figure.

## Correction (rule 6)

The first version (status 2134970907131363333) printed 136.7M, $187,861, 21.2% and 63.8%, and the image showed two-decimal percentages and $23.86M. Rule 6 calls for three significant figures and whole-number percentages at 10% and up. Figures are correct; formatting is not. Fixed: deleted ~11:37 UTC and reposted with ~137M, ~$188K, 21%, 64% and a redrawn image (legend $23.9M 54%, $7.42M 17%, $12.6M 29%, $188K 0.43%; rounded shares sum to ~100.4%). Repost: https://x.com/AgentRails_/status/2134976654170796457

## Solana (not used)

Paper's Solana census: 49,477,928 settlements, 227,133 payers, 23,743 recipients, $9,032,706.12 gross; confirmed-facilitator upper bound only.
