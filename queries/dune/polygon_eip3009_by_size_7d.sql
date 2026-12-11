-- AgentRails: Polygon EIP-3009 USDC transfers, split by size. Last 7 full days, UTC.
-- Dune: https://dune.com/queries/9287652 . Cross-check: dune/polygon_eip3009_7d_check_rawlogs.sql (Dune 9287673)
WITH auth AS (
    SELECT tx_hash, bytearray_substring(topic1, 13, 20) AS authorizer
    FROM polygon.logs
    WHERE contract_address = 0x3c499c542cef5e3811e1192ce70d8cc03d5c3359
      AND topic0 = 0x98de503528ee59b575ef0c0a2576a82497bfc029a5685b209e9ec333479b10a5
      AND block_time >= date_trunc('day', now()) - interval '7' day
      AND block_time <  date_trunc('day', now())
),
t AS (
    SELECT tr.tx_from AS submitter, tr."from" AS payer, tr."to" AS recipient, tr.amount, tr.amount_usd
    FROM tokens.transfers tr
    JOIN auth a ON a.tx_hash = tr.tx_hash AND a.authorizer = tr."from"
    WHERE tr.blockchain = 'polygon'
      AND tr.contract_address = 0x3c499c542cef5e3811e1192ce70d8cc03d5c3359
      AND tr.block_time >= date_trunc('day', now()) - interval '7' day
      AND tr.block_time <  date_trunc('day', now())
),
b AS (SELECT *, CASE WHEN amount < 1 THEN 'under $1' ELSE '$1 and up' END AS bucket FROM t),
pp AS (SELECT bucket, payer, COUNT(*) AS n FROM b GROUP BY 1, 2),
rk AS (SELECT bucket, n, ROW_NUMBER() OVER (PARTITION BY bucket ORDER BY n DESC) AS r FROM pp)
SELECT b.bucket,
       COUNT(*) AS payments,
       SUM(b.amount_usd) AS volume_usd,
       COUNT(DISTINCT b.payer) AS payers,
       COUNT(DISTINCT b.recipient) AS recipients,
       COUNT(DISTINCT b.submitter) AS submitters,
       SUM(CASE WHEN b.amount = 0.01 THEN 1 ELSE 0 END) * 1.0 / COUNT(*) AS share_exactly_1c,
       (SELECT SUM(n) FROM rk WHERE rk.bucket = b.bucket AND r <= 10) * 1.0 / COUNT(*) AS top10_payer_share,
       (SELECT SUM(n) FROM rk WHERE rk.bucket = b.bucket AND r <= 50) * 1.0 / COUNT(*) AS top50_payer_share
FROM b
GROUP BY 1
ORDER BY 1 DESC;
