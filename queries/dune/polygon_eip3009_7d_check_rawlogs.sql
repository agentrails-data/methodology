-- AgentRails check: Polygon EIP-3009 USDC, last 7 full days UTC, rebuilt from raw Transfer logs (no tokens.transfers)
-- Dune: https://dune.com/queries/9287673 (cross-check for 9287652)
WITH w AS (SELECT date_trunc('day', now()) - interval '7' day AS t0, date_trunc('day', now()) AS t1),
auth_raw AS (
  SELECT l.tx_hash, bytearray_substring(l.topic1, 13, 20) AS a
  FROM polygon.logs l, w
  WHERE l.contract_address = 0x3c499c542cef5e3811e1192ce70d8cc03d5c3359
    AND l.topic0 = 0x98de503528ee59b575ef0c0a2576a82497bfc029a5685b209e9ec333479b10a5
    AND l.block_time >= w.t0 AND l.block_time < w.t1
),
auth AS (SELECT DISTINCT tx_hash, a FROM auth_raw),
tr AS (
  SELECT l.tx_hash, l.index, bytearray_substring(l.topic1, 13, 20) AS payer, CAST(bytearray_to_uint256(l.data) AS double) / 1e6 AS amt
  FROM polygon.logs l, w
  WHERE l.contract_address = 0x3c499c542cef5e3811e1192ce70d8cc03d5c3359
    AND l.topic0 = 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef
    AND l.block_time >= w.t0 AND l.block_time < w.t1
),
m AS (SELECT DISTINCT tr.tx_hash, tr.index, tr.payer, tr.amt FROM tr JOIN auth ON auth.tx_hash = tr.tx_hash AND auth.a = tr.payer),
b AS (SELECT *, CASE WHEN amt < 1 THEN 'under_1' ELSE '1_plus' END AS bucket FROM m),
pp AS (SELECT bucket, payer, COUNT(*) AS n FROM b GROUP BY 1, 2),
rk AS (SELECT bucket, n, ROW_NUMBER() OVER (PARTITION BY bucket ORDER BY n DESC) AS r FROM pp)
SELECT b.bucket, COUNT(*) AS payments, SUM(b.amt) AS volume_usd, COUNT(DISTINCT b.payer) AS payers,
  (SELECT SUM(n) FROM rk WHERE rk.bucket = b.bucket AND r <= 50) * 1.0 / COUNT(*) AS top50_payer_share,
  (SELECT COUNT(*) FROM auth_raw) AS auth_logs
FROM b GROUP BY 1
