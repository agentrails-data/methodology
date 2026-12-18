# Stripe referral fees on shared payment tokens (AgentRails post, Dec 18, 2026)

Posted from @AgentRails_ at ~5:02 PM ET (22:02 UTC), with an image we made.

## Source

- Stripe docs, "Collect referral fees with shared payment tokens": https://docs.stripe.com/agentic-commerce/concepts/shared-payment-tokens/referral-fees (read Dec 18, 2026). Page carries a private preview banner: access has to be requested for both the token-issuing account and the account that consumes the token.
- Stripe docs, "Shared payment tokens": https://docs.stripe.com/agentic-commerce/concepts/shared-payment-tokens (read Dec 18, 2026). SPTs listed as available in the US, Canada and select European countries (34 country codes). Code samples use API version 2026-09-30.preview.
- Trigger: The Information's Dec 18, 2026 report that Stripe is testing agent commissions, as summarized by PYMNTS. Used only as the news hook. Every figure in the post comes from the Stripe docs.

## What the post uses from the docs

| Claim in post | Docs basis |
|---|---|
| Cap is 50% of the sale | `referral_fee_details[referral_fee_percent]`: "from 0 through 50, with up to two decimal places" |
| Rate agreed up front, set on each token | "Before you issue tokens with referral fees, agree on the fee percentage and which business pays it." Fee is added per issued token |
| Fee figured on every captured amount; $80 at 5% = $4.00 | "Stripe applies the fee percentage to each captured amount." The $80.00 / 5% / $4.00 example is Stripe's own |
| Separate monthly invoice; buyer's charge and merchant proceeds unchanged | "invoices it separately, preserving the buyer's payment amount and the proceeds from that payment"; "Stripe batches referral fees monthly" |
| Refunds and chargebacks don't reverse the fee | "Refunding or disputing the buyer's payment doesn't reverse the referral fee. Referral fee reversals aren't supported during private preview." |
| Merchant reads the rate before charging; don't use a mismatched token | Seller retrieves the granted token and reads `referral_fee_details.rate.percentage`; "If the percentage doesn't match your agreement, don't use the token." |
| Token with fee terms can't be turned into card credentials outside Stripe, even at 0% | "You can't resolve an SPT with referral fee terms into credentials for processing outside Stripe, including when the percentage is `0`." |

Image row "Who pays: merchant or its platform": "The fee-paying business can be the seller or the seller's platform, as agreed upon with the token issuer."

## Not used

- Any live rate. Neither Stripe nor The Information names a rate in use or the agents and merchants in the test.
- Third-party claims of a $0.15 fee per SPT issued and a $0.50 card minimum. Not confirmed on a Stripe page we read.
- Connect details (which account the fee entry lands on). Accurate but not needed for the post.

## Duplicate check

No earlier AgentRails main post on SPT referral fees. Earlier SPT mention only in a Nov 17 reply to @jeff_weinstein.
