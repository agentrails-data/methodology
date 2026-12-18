# 2026-12-18 Pix, Dec 1-17 vs same days of 2025 (CardRails)

Type: central bank open data, pulled by us.
Account: @CardRails

## Source
- Banco Central do Brasil, Olinda OData service SPI, series `PixLiquidadosAtual` (daily settled Pix to end users), read ~23:00 UTC Dec 18, 2026:
  - `https://olinda.bcb.gov.br/olinda/servico/SPI/versao/v1/odata/PixLiquidadosAtual?$filter=Data%20ge%202026-11-25&$orderby=Data%20asc&$select=Data,Quantidade,Total&$format=json`
  - same query for `Data ge 2025-12-01 and Data le 2025-12-31`
  - `Total` is in thousands of reais (Dec 4: 188,188,204.21 = R$188.2B).

## Figures
- Dec 1-17, 2026: 4,634,340,047 payments, R$2,246.5B
- Dec 1-17, 2025: 3,977,393,338 payments, R$1,831.6B
- Days at 300M+ in Dec 2026 so far: Dec 1 (301.5M), Dec 4 (330.5M), Dec 5 (300.5M), Dec 10 (308.5M), Dec 11 (300.9M) = 5
- Days at 300M+ in all of Dec 2025: Dec 5 (313.3M) = 1
- Dec 4, 2026 (Fri): 330,506,576 payments, R$188.2B, average R$569.39 (series `Media`)
- Dec 5, 2026 (Sat): 300,465,484 payments, R$58.8B, average R$195.64

## Math
- Count: 4,634.3M / 3,977.4M - 1 = +16.5%
- Value: 2,246.5 / 1,831.6 - 1 = +22.7%
- Weekday mix checked: both windows have 2 Saturdays and 2 Sundays, so no calendar adjustment.

## Not done
- No USD conversion in the post (FX left out on purpose).
- Dec 18, 2026 not in the series yet when pulled.

Image: grouped bar chart, daily counts Dec 1-17, 2025 vs 2026, 300M line, made by us (redrawn in the browser for upload, same data).
Post: https://x.com/CardRails/status/2134061351328952560 (~5:58 PM ET Dec 18, posted directly)
