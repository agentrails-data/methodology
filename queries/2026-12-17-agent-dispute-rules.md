# 2026-12-17 Agent dispute rules: Substack issue and X thread (AgentRails)

Type: rules and specs, not usage data. What each network rulebook or protocol spec says about agent purchases that go wrong. No dispute volumes are public.

Published:
- Substack: https://agentrails.substack.com/p/visa-wrote-11-rules-for-ai-agents ("Visa wrote 11 rules for AI agents. None of them settle a dispute."), Dec 17, 2026 ~3:36 AM ET (~08:36 UTC), free for everyone, sent by email.
- X thread, 6 posts: https://x.com/AgentRails_/status/2133483737358991587 (Dec 17, 2026 3:45 AM ET / 08:45 UTC). Last post links the Substack issue.

## Sources (checked 2026-12-17 UTC)
- Visa Core Rules and Visa Product and Service Rules, edition Oct 24, 2026: https://usa.visa.com/dam/VCOM/download/about-visa/visa-rules-public.pdf
  - 4.1.23 Agentic Platform Requirements, pp. 263-268, subsections 4.1.23.1 to 4.1.23.11. Each subsection shows "Last Updated Apr 2026". No effective-date tags.
  - 4.1.23.3: consent to tokenize and use the cardholder-defined instruction; state the instruction's expiry; cardholder acknowledges responsibility for the provider's actions.
  - 4.1.23.4: "Use only the Cardholder-defined criteria for purchasing the goods or services."
  - 4.1.23.8: order confirmation available to the cardholder "for at least 120 days from the Processing Date."
  - 4.1.23.9: repeated agentic transactions continue until the cardholder changes or cancels the instruction, or it expires.
  - 4.1.23.10 (ID# 0031176): "A Cardholder is responsible for any actions taken by an Agentic Payment Provider."
  - No dispute or chargeback language anywhere in 4.1.23.
  - 1.7.6.1 Reimbursement for Valid Transactions (ID# 0006558, p. 134): includes "An Agentic Transaction processed in accordance with a Cardholder's payment instructions."
- Mastercard agentic commerce developer guide, dispute resolution: https://developer.mastercard.com/merchant-cloud/documentation/tutorials-and-guides/agentic-commerce-guide/22/ . Says Mastercard and Visa confirmed existing dispute frameworks and chargeback rules apply to agentic transactions; merchants can't require consumers to waive dispute rights; networks are developing agent-specific dispute protocols. No date given.
- Mastercard, trust and intelligence services, Sept 30, 2026: https://www.mastercard.com/global/en/news-and-trends/press/2026/september/new-trust-and-intelligence-services.html . Agent Pay Trust Framework: identity, intent, controls, execution, intelligence.
- OpenAI Delegated Payment Spec (ACP): https://developers.openai.com/commerce/specs/payment . Key points: OpenAI is not the merchant of record; "Settlement, refunds, chargebacks, and compliance remain with the merchant and their PSP."
- Worldpay, Reshmi Suresh, "Agentic commerce liability is still being written," Jul 30, 2026 (modified Aug 11): https://worldpay.com/en/insights/articles/agentic-commerce-liability-is-still-being-written . No liability shift yet; properly authenticated, tokenized agent transactions follow existing tokenized rules (issuer carries fraud risk); "agent bought the wrong thing" is a dispute, not fraud, with no clean answer. Points to EMVCo's task force.
- American Express agentic commerce page: https://www.americanexpress.com/en-us/company/agentic-commerce/ . Agent Purchase Protection for US Amex credit cards. Conditions: agent registered with Amex and integrated with ACE; Amex receives the Card Member-authenticated purchase intent; return attempted with the merchant first where possible; vague intent like "best" may not qualify. Registered-agent list "Coming soon"; full terms to be published later. Announced Apr 14, 2026 (Worldpay article and the page's 4/14/2026 ACE spec date).
- TRM Labs, "Who's Actually Paying?": https://www.trmlabs.com/trm-tech-blog/whos-actually-paying-measuring-ai-agent-payments-onchain . 99.6% of x402 volume in USDC (same source as queries/2026-12-14-trm-agent-share.md).
- Circle Research, Refund Protocol: https://www.circle.com/blog/refund-protocol-non-custodial-dispute-resolution-for-stablecoin-payments . Opt-in escrow and arbiter-mediated refunds for ERC-20 payments.
- Prava integrates Mastercard Agent Pay and Verifiable Intent: https://idtechwire.com/prava-integrates-mastercard-agent-pay-and-verifiable-intent-for-ai-commerce/ . Dec 15, 2026 date from the source map doc (Agent Payments 全栈地图, section 3).

## Figures and counts used
- 11 subsections in Visa 4.1.23; pages 263 to 268; 120-day order confirmation.
- 99.6% USDC (TRM Labs).
- No dollar or dispute volumes. None are public for agent transactions.

## Wording calls
- "Amex is the only network offering to cover agent error": no equivalent commitment found from Visa or Mastercard in their rules or developer pages as of Dec 17.
- Visa's dispute-waiver rule for merchants is quoted by secondary sources but was not found in the parts of the PDF we read, so it's not used.
- Visa Compelling Evidence 3.0 changes (Oct 24, 2026) are reported secondhand only; not used.

## Image
- Comparison card made by us from the figures above: queries/img/2026-12-17-agent-disputes-card.png (portrait, 1200x1600). Alt text set on X.

## Overlap check
- Checked against the 5 earlier Substack issues (Dec 11 to Dec 17). None covered dispute or liability rules. The Dec 17 "Agent Checkout Specs Have Gone Quiet" issue covered ACP, AP2 and TAP repo activity, not their liability terms.

## Not done
- Mastercard Chargeback Guide not read directly.
- EMVCo agentic payments task force output not checked.
- No merchant-side data on how many agent disputes have been filed.

Post wording (thread, key lines): "Visa's Oct 24 rulebook added a full section on AI agents. 11 subsections, pages 263 to 268." / "One line covers liability: "A Cardholder is responsible for any actions taken by an Agentic Payment Provider."" / "There's nothing in it on disputes." / "x402 settles onchain, 99.6% in USDC per TRM Labs. No issuer, no chargeback."
Post: https://x.com/AgentRails_/status/2133483737358991587 (thread of 6; last post 2133483750118039729 links the Substack issue)
