# 2026-12-18 US instant rails vs Fedwire, Q3 2026 (CardRails)

Type: official volume data, three rails, same calendar quarter.
Account: @CardRails

## Sources
- FedNow quarterly statistics, Q3 2026 release (Oct 20, 2026): 6,376,467 settled payments, $370,862,703,867. Same pull as queries/2026-12-17-fednow-q3.md.
- The Clearing House, RTP Q3 2026: "150 million transactions totaling $621 billion" (rounded by TCH). Same pull as the Dec 17 self-reply in queries/2026-12-17-fednow-q3.md.
- Fedwire Funds Service quarterly statistics (Oct 2026 release): https://www.frbservices.org/wp-content/uploads/102026-quarterly-september-funds-ascii.txt
  - 2026 Q3: 58,203,990 transfers originated, $313,945,905 million, $5.39M average per transfer. Pulled 2026-12-18 ~07:40 UTC.
- FedNow cross-border start Jan 4, 2027: Digital Transactions, Dec 17, 2026 (https://www.digitaltransactions.net/fednow-says-42-of-participants-only-use-it-for-instant-payments/), same date as the Fed's Dec 9 post cited in the Dec 17 note.
- Cross-check: Contrary Research "Cutting Edges 2026" uses the same three inputs and gets ~0.32% for RTP + FedNow value vs Fedwire.

## Math (ours)
- Count: (150,000,000 + 6,376,467) / 58,203,990 = 2.69x (post says 2.7x)
- Value: (621B + 370.86B) / 313,945.9B = 0.316% (post says 0.32%)
- FedNow average: 370.86B / 6,376,467 = $58,161 (post says ~$58K)
- RTP average: 621B / 150M = $4,140 (post says ~$4.1K; rounded inputs)

## Caveats
- Bases differ: FedNow counts settled customer credit transfers only; Fedwire counts transfers originated; TCH gives rounded totals.
- Overlap with earlier posts: FedNow Q3 (Dec 16), RTP same quarter (Dec 17 self-reply) and the Jan 4 cross-border date (Dec 16 quote post) were already posted. New in this post: the Fedwire comparison (count and value). Duplicate check missed the Dec 16-17 FedNow posts because only the last ~24 hours of the timeline were checked; noted for next time (check pull notes too).
- Not used: Digital Transactions' "42% of participants use FedNow only for instant payments" (no denominator or source given).

Image: data card made by us (table of the three rails plus 2.7x, 0.32%, Jan 4). No figures changed.
Post: https://x.com/CardRails/status/2133828235779842279 (Dec 18, 2026 ~2:45 AM ET), posted directly.
