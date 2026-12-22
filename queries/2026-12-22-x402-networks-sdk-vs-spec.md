# 2026-12-22 x402 networks: SDK code vs spec only

Account: @AgentRails_. Post (posted directly, with image): https://x.com/AgentRails_/status/2135343521267622097, 2026-12-22 11:55 UTC (6:55 AM ET). Image made by us.

## Sources, read 2026-12-22 ~11:50 UTC

- Repo x402-foundation/x402, default branch at e710b4a (committed 2026-12-22 10:05 UTC)
- Commit 93ac840 (2026-12-17 15:38 UTC, PR #4791): moves Sui and Atto out of the supported lists into "Spec-only networks", with TRON, Bitcoin Lightning, and Starknet. Adds Casper to the supported list
- Commit c95f6d0 (2026-12-18 15:06 UTC, PR #4810): same change on the `exact` scheme page
- docs/sdk-features.md, network table by SDK
- Live docs page, checked in a browser: https://docs.x402.org/core-concepts/network-and-token-support

## Networks by SDK

| Networks | TypeScript | Go | Python |
|---|---|---|---|
| EVM, Solana | Yes | Yes | Yes |
| TON, Cardano | Yes | No | Yes |
| Casper | Yes | Yes | No |
| Algorand, Stellar, Aptos, Hedera, Keeta, NEAR, Canton, Concordium, XRPL | Yes | No | No |
| Sui, Atto, TRON, Bitcoin Lightning, Starknet | Spec only | No | No |

2 + 2 + 1 + 9 = 14 networks with code, all EVM chains counted as one. We checked the table against the mechanisms folders in all three SDKs. For the five spec-only networks the repo's file list shows no SDK folder.

Limits: this covers the official repo only. Third parties can have their own code for a spec-only network. Code in an SDK says nothing about usage.
