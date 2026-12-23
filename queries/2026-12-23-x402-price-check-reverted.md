# 2026-12-23 x402: price check reverted

Account: @AgentRails_. Post (posted directly, with image): https://x.com/AgentRails_/status/2135726299566260319, 2026-12-23 13:16 UTC (8:16 AM ET). Image made by us. Replaces the 05:29 UTC post (status 2135608682901909723), deleted because the price check it described is no longer in the repo.

## Sources, read 2026-12-23 ~13:10 UTC

- Added: commit dcd6d4f6, PR #3922, 2026-12-22 23:50:44 UTC
- Reverted: commit ca9f6bb6, PR #4883, 2026-12-23 11:12:37 UTC. 11 hours 22 minutes later
- PR #3922 comments: phdargen recommended the revert ("the server is the price authority"); mialbu agreed and reverted. Both give the same reason: maxAmountPerPayment already enforces a maximum before signing
- Default cap still $1: DEFAULT_MAX_AMOUNT_PER_PAYMENT in typescript/packages/core/src/client/x402Client.ts at 8d9eac7

Limit: the $0.01 to $0.10 case is a worked example from the cap's rules.
