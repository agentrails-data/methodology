# 2026-12-17 EURCV vs EURC: which tracker you use decides the #1 euro stablecoin (CardRails)

Type: cross-check of public trackers and onchain data.
Account: @CardRails

## Event
- Dec 16, 2026: three Ethereum transactions minted 500M EURCV to a single address. Reported the same way by The Defiant, Bitbase, Stablecoins Are Eating The World and others; Société Générale said it is using EURCV for intra-group treasury transfers (The Big Whale report, Dec 16). Outlets do not publish the address or tx hashes; Etherscan not opened in Chrome (security check page), read via web fetch only.

## Figures (as read Dec 17, 2026)
| Source | EURCV | EURC | Read |
|---|---|---|---|
| DefiLlama, euro peg list | $712.85M market cap (+293% 1d) | $516.46M | stored copy ~07:34 UTC |
| CoinGecko | circulating 170.928M, total supply 670.242M, market cap $182.19M | circulating 484.028M, market cap $517.74M | ~17:55 UTC (EURCV), ~08:41 UTC (EURC) |
| Etherscan, contract 0x5f7827fdeb7c20b443265fc2f40845b715385ff2 | max total supply 640,639,200.93 on Ethereum; 7,399 holders | n/a | Dec 17 |

- Etherscan's 640.6M matches the ~640.6M "after burns" figure one outlet reported (Coinotag teaser; full text not read).
- CoinGecko total supply 670.2M covers all chains (Ethereum, Solana, Stellar, XRPL, Canton listed); it counts only 170.9M as circulating, i.e. the new mint is excluded.
- Earlier baseline (DefiLlama via secondary sources): Oct 18 EURC 444.6M, EURCV 167.8M; Nov 4 EURC ~€456M, EURCV €173.8M.
- Not used: Stablecoins Are Eating The World's "EURC €517M" (looks like a dollar figure labeled in euros) and "EURCV €608M" (doesn't match the trackers above).

## EBA link
- EBA Report on Stablecoin Market Developments (Dec 1, 2026), note to Figures 1 and 2: "EBA calculations based on the ESMA MiCA register and market data from CoinGecko." See queries/2026-12-17-eba-mica-emt-share.md.
- Post says the regulator's source "still has EURC ahead" (true of CoinGecko circulating as read). It does not predict the next EBA report.

## Overlap check
- @CardRails EBA post 19 minutes earlier covers Sept 30 shares; this post is the Dec 16-17 tracker split. No earlier EURCV post.

## Post
Posted directly from @CardRails 2026-12-17 ~7:12 PM ET: https://x.com/CardRails/status/2133715610781831270
Image made by us: queries/img/2026-12-17-eurcv-vs-eurc-trackers.png (DefiLlama dollars and CoinGecko token counts shown in separate panels).
