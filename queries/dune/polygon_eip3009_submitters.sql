-- AgentRails: who submits EIP-3009 USDC transfers on Polygon? Last 30 full days, UTC.
-- The submitter (tx sender) is usually the facilitator or relayer paying gas.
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
)
SELECT submitter,
       COUNT(*) AS payments,
       COUNT(DISTINCT payer) AS payers,
       COUNT(DISTINCT recipient) AS recipients,
       SUM(amount_usd) AS volume_usd,
       approx_percentile(amount, 0.5) AS median_amount
FROM t
GROUP BY 1
ORDER BY 2 DESC
LIMIT 20;
