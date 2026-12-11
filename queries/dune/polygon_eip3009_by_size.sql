-- AgentRails: Polygon EIP-3009 USDC transfers, split by size. Last 30 full days, UTC.
-- Dune: https://dune.com/queries/9286528
-- EIP-3009 (transferWithAuthorization) is how x402 settles. Not every EIP-3009 transfer is x402.
-- AuthorizationUsed(address indexed authorizer, bytes32 indexed nonce) on native USDC.
WITH auth AS (
    SELECT tx_hash, bytearray_substring(topic1, 13, 20) AS authorizer
    FROM polygon.logs
    WHERE contract_address = 0x3c499c542cef5e3811e1192ce70d8cc03d5c3359
      AND topic0 = 0x98de503528ee59b575ef0c0a2576a82497bfc029a5685b209e9ec333479b10a5
      AND block_time >= date_trunc('day', now()) - interval '30' day
      AND block_time <  date_trunc('day', now())
),
t AS (
    SELECT tr.tx_from AS submitter, tr."from" AS payer, tr."to" AS recipient, tr.amount, tr.amount_usd
    FROM tokens.transfers tr
    JOIN auth a ON a.tx_hash = tr.tx_hash AND a.authorizer = tr."from"
    WHERE tr.blockchain = 'polygon'
      AND tr.contract_address = 0x3c499c542cef5e3811e1192ce70d8cc03d5c3359
      AND tr.block_time >= date_trunc('day', now()) - interval '30' day
      AND tr.block_time <  date_trunc('day', now())
),
b AS (SELECT *, CASE WHEN amount < 1 THEN 'under_1' ELSE '1_plus' END AS bucket FROM t),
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
GROUP BY 1;
