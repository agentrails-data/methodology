# 2026-12-22 NEAR Intents on x402, what the merged spec says about refunds

Account: @AgentRails_. Post (posted directly, with image): https://x.com/AgentRails_/status/2135193131071209482, 2026-12-22 01:58 UTC (Dec 21, 8:58 PM ET).

## Sources

- Spec: x402-foundation/x402, `specs/schemes/exact/scheme_exact_nearintents.md`, PR #3370, commit 642157b, merged 2026-12-16 16:56 UTC. Read 2026-12-22 ~01:55 UTC on main at 33e812f.
- Announcement: @near_intents thread, Dec 21, 9:53 AM ET (status 2135025970839171342).
- Core spec follow-up: PR #4799, open when read.

## Claims and where they come from

| As posted | Source |
|---|---|
| First cross-chain option; buyer gets it back if a payment can't complete | NEAR Intents' thread, attributed to them. "First" not independently checked |
| Refunds come back minus a fee | Spec, Refunds: `REFUNDED` is net of 1Click's `refundFee`. The spec gives no amount |
| Delivery and refund both fail: not returned automatically | Spec, Refunds: `FAILED` |
| Compliance block: held, not returned automatically | Spec, Refunds: `KYT_BLOCKED` |
| Settlement backend holds the money between deposit and delivery | Spec, Trust Model |
| No SDK in the x402 repo as of Dec 21 | Our search of the repo: only files under `specs/` mention the scheme. NEAR says the SDK is next |

## Replies, 2026-12-22 01:52-02:01 UTC

| To | Figures and source |
|---|---|
| @t3rn_io | Base EIP-3009 transfer carries payer, payee, amount and nonce, no URL; signed receipt is an optional extension. From third-party protocol notes |
| @near_intents | Refund fee and compliance hold, same spec |
| @Bankless | Spec only, no code in the repo, same check |
| @MerlinEgalite | x402scan past 7 days, $274,211 across 4,751 sellers; less the top 10 ($221,651) = $52,560 / 4,741 = ~$11 each (our math). queries/2026-12-21-x402-scoreboard-week1.md |
| @IkerNear | Question on how the refund fee is set. No figures; $0.01 call is our illustration |

## Replies, 2026-12-22 03:43-03:53 UTC

| To | Figures and source |
|---|---|
| @Mubaraqkhan | Same spec: a client must not fund a new quote while an operation is pending; `REFUNDED` is net of `refundFee`. "Free to try again" is our reading: we found no limit on retries after a refund |
| @AgentBotega | Separate topic. $323 / 74,158 = $0.004356, posted as $0.0044. Their post says $0.0049. Both inputs are theirs, not checked against Base data |
